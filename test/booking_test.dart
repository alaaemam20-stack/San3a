import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/booking/data/models/availability_model.dart';
import 'package:san_aa/features/booking/data/models/booking_model.dart';
import 'package:san_aa/features/booking/domain/entity/availability_entity.dart';
import 'package:san_aa/features/booking/domain/entity/booking_entity.dart';
import 'package:san_aa/features/booking/domain/repo/booking_repository.dart';
import 'package:san_aa/features/booking/presentation/view_model/worker_profile_cubit.dart';
import 'package:san_aa/features/booking/presentation/view_model/worker_profile_state.dart';
import 'package:san_aa/features/home/domain/entity/worker_entity.dart';

class _FakeBookingRepository implements BookingRepository {
  bool shouldFail = false;

  @override
  Future<Either<Failure, AvailabilityEntity?>> getWorkerAvailability(
    int workerId,
  ) async {
    if (shouldFail) {
      return const Left(Failure('Network error'));
    }
    return const Right(
      AvailabilityEntity(
        id: '1',
        workerId: 1,
        workingDays: [6, 7, 1, 2, 3, 4],
        dayOff: 5,
        timeSlots: ['09:00 ص', '11:00 ص', '01:00 م'],
        isAvailable: true,
      ),
    );
  }

  @override
  Future<Either<Failure, BookingEntity>> createBooking({
    required int workerId,
    required String workerName,
    required String workerJob,
    required String workerAvatar,
    int? categoryId,
    required String serviceName,
    required String date,
    required String time,
    required int price,
    required String appointmentText,
  }) async {
    if (shouldFail) {
      return const Left(Failure('Server error'));
    }
    return Right(
      BookingEntity(
        id: '10',
        workerId: workerId,
        workerName: workerName,
        workerJob: workerJob,
        workerAvatar: workerAvatar,
        categoryId: categoryId,
        serviceName: serviceName,
        date: date,
        time: time,
        price: price,
        status: 'pending',
        createdAt: '2026-12-09T20:00:00',
        updatedAt: '2026-12-09T20:00:00',
      ),
    );
  }
}

void main() {
  const sampleWorker = WorkerEntity(
    id: '1',
    name: 'أحمد محمد',
    avatar: 'assets/images/workers/worker_2.jpg',
    job: 'سباك',
    address: 'مدينة نصر',
    rate: 4.8,
    mission: 'إصلاح تسربات',
    price: 200,
    categoryId: 1,
    reviewsCount: 0,
    completedJobsCount: 0,
    isVerified: false,
  );

  test('AvailabilityModel and BookingModel parse db.json format', () {
    final availability = AvailabilityModel.fromJson({
      'id': '1',
      'workerId': 1,
      'workingDays': [6, 7, 1, 2, 3, 4],
      'dayOff': 5,
      'timeSlots': ['09:00 ص', '11:00 ص'],
      'isAvailable': true,
    });
    expect(availability.workerId, 1);
    expect(availability.timeSlots.length, 2);

    final booking = BookingModel.fromJson({
      'id': '1',
      'workerId': 2,
      'workerName': 'محمد علي',
      'workerJob': 'كهربائي',
      'workerAvatar': '',
      'categoryId': 2,
      'serviceName': 'خدمة الكهرباء',
      'date': '2026-12-16',
      'time': '09:00 ص',
      'price': 250,
      'status': 'pending',
      'createdAt': '2026-12-09T10:15:00+02:00',
      'updatedAt': '2026-12-09T10:15:00+02:00',
    });
    expect(booking.id, '1');
    expect(booking.status, 'pending');
  });

  test(
    'WorkerProfileCubit loads availability, selects slots, and submits booking',
    () async {
      final cubit = WorkerProfileCubit(_FakeBookingRepository());
      await cubit.loadAvailability(1);

      expect(cubit.state, isA<WorkerProfileLoaded>());
      var loaded = cubit.state as WorkerProfileLoaded;
      expect(loaded.availableDates.isNotEmpty, true);
      expect(loaded.availableDates.any((d) => d.weekday == 5), false);

      cubit.selectDate(1);
      cubit.selectTime(1);
      loaded = cubit.state as WorkerProfileLoaded;
      expect(loaded.selectedDateIndex, 1);
      expect(loaded.selectedTimeIndex, 1);

      final emitted = <WorkerProfileState>[];
      final sub = cubit.stream.listen(emitted.add);
      await cubit.submitBooking(sampleWorker);
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();

      expect(emitted.any((s) => s is WorkerProfileBookingSuccess), true);
      await cubit.close();
    },
  );
}
