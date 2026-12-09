import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/features/booking/domain/entity/availability_entity.dart';
import 'package:san_aa/features/booking/domain/repo/booking_repository.dart';
import 'package:san_aa/features/booking/presentation/view_model/worker_profile_state.dart';
import 'package:san_aa/features/home/domain/entity/worker_entity.dart';

@injectable
class WorkerProfileCubit extends Cubit<WorkerProfileState> {
  final BookingRepository repository;

  WorkerProfileLoaded? _lastLoaded;

  WorkerProfileCubit(this.repository) : super(WorkerProfileInitial());

  Future<void> loadAvailability(int workerId) async {
    emit(WorkerProfileLoading());

    final result = await repository.getWorkerAvailability(workerId);
    if (isClosed) return;

    result.fold((failure) => emit(WorkerProfileError(failure.message)), (
      availability,
    ) {
      final dates = _buildAvailableDates(availability);
      final loaded = WorkerProfileLoaded(
        availability: availability,
        availableDates: dates,
        selectedDateIndex: 0,
        selectedTimeIndex: 0,
      );
      _lastLoaded = loaded;
      emit(loaded);
    });
  }

  void selectDate(int index) {
    final current = _lastLoaded;
    if (current == null ||
        index < 0 ||
        index >= current.availableDates.length) {
      return;
    }
    _lastLoaded = current.copyWith(selectedDateIndex: index);
    emit(_lastLoaded!);
  }

  void selectTime(int index) {
    final current = _lastLoaded;
    final slots = current?.availability?.timeSlots ?? const [];
    if (current == null || index < 0 || index >= slots.length) {
      return;
    }
    _lastLoaded = current.copyWith(selectedTimeIndex: index);
    emit(_lastLoaded!);
  }

  Future<void> submitBooking(WorkerEntity worker) async {
    final current = _lastLoaded;
    if (current == null) return;
    final slots = current.availability?.timeSlots ?? const [];
    if (current.availableDates.isEmpty || slots.isEmpty) return;

    _lastLoaded = current.copyWith(isSubmitting: true);
    emit(_lastLoaded!);

    final selectedDate = current.availableDates[current.selectedDateIndex];
    final selectedTime = slots[current.selectedTimeIndex];
    final isoDate = _formatIsoDate(selectedDate);
    final appointmentText = '${formatArabicDate(selectedDate)} - $selectedTime';

    final result = await repository.createBooking(
      workerId: int.tryParse(worker.id) ?? 0,
      workerName: worker.name,
      workerJob: worker.job,
      workerAvatar: worker.avatar,
      categoryId: worker.categoryId,
      serviceName: _resolveServiceName(worker),
      date: isoDate,
      time: selectedTime,
      price: worker.price,
      appointmentText: appointmentText,
    );

    if (isClosed) return;

    result.fold(
      (failure) {
        _lastLoaded = current.copyWith(isSubmitting: false);
        emit(WorkerProfileError(failure.message));
      },
      (booking) {
        _lastLoaded = current.copyWith(isSubmitting: false);
        emit(
          WorkerProfileBookingSuccess(
            booking: booking,
            appointmentText: appointmentText,
          ),
        );
        emit(_lastLoaded!);
      },
    );
  }

  List<DateTime> _buildAvailableDates(AvailabilityEntity? availability) {
    final workingDays = availability?.workingDays ?? const [6, 7, 1, 2, 3, 4];
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final result = <DateTime>[];

    for (int offset = 1; offset <= 14 && result.length < 7; offset++) {
      final candidate = today.add(Duration(days: offset));
      if (workingDays.contains(candidate.weekday)) {
        result.add(candidate);
      }
    }
    return result;
  }

  String _formatIsoDate(DateTime d) {
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '${d.year}-$m-$day';
  }

  static String formatArabicDate(DateTime d) {
    const months = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  static String arabicShortWeekday(int weekday) {
    switch (weekday) {
      case DateTime.saturday:
        return 'سبت';
      case DateTime.sunday:
        return 'أحد';
      case DateTime.monday:
        return 'إثنين';
      case DateTime.tuesday:
        return 'ثلاثاء';
      case DateTime.wednesday:
        return 'أربعاء';
      case DateTime.thursday:
        return 'خميس';
      case DateTime.friday:
        return 'جمعة';
      default:
        return '';
    }
  }

  String _resolveServiceName(WorkerEntity worker) {
    switch (worker.categoryId) {
      case 1:
        return 'خدمة السباكة';
      case 2:
        return 'خدمة الكهرباء';
      case 3:
        return 'خدمة النقاشة';
      case 4:
        return 'خدمة النجارة';
      default:
        return 'خدمة ${worker.job}';
    }
  }
}
