import 'package:san_aa/features/booking/domain/entity/availability_entity.dart';
import 'package:san_aa/features/booking/domain/entity/booking_entity.dart';

abstract class WorkerProfileState {}

class WorkerProfileInitial extends WorkerProfileState {}

class WorkerProfileLoading extends WorkerProfileState {}

class WorkerProfileLoaded extends WorkerProfileState {
  final AvailabilityEntity? availability;
  final List<DateTime> availableDates;
  final int selectedDateIndex;
  final int selectedTimeIndex;
  final bool isSubmitting;

  WorkerProfileLoaded({
    required this.availability,
    required this.availableDates,
    required this.selectedDateIndex,
    required this.selectedTimeIndex,
    this.isSubmitting = false,
  });

  WorkerProfileLoaded copyWith({
    int? selectedDateIndex,
    int? selectedTimeIndex,
    bool? isSubmitting,
  }) {
    return WorkerProfileLoaded(
      availability: availability,
      availableDates: availableDates,
      selectedDateIndex: selectedDateIndex ?? this.selectedDateIndex,
      selectedTimeIndex: selectedTimeIndex ?? this.selectedTimeIndex,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

class WorkerProfileBookingSuccess extends WorkerProfileState {
  final BookingEntity booking;
  final String appointmentText;

  WorkerProfileBookingSuccess({
    required this.booking,
    required this.appointmentText,
  });
}

class WorkerProfileError extends WorkerProfileState {
  final String message;

  WorkerProfileError(this.message);
}
