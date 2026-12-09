import 'package:dartz/dartz.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/booking/domain/entity/availability_entity.dart';
import 'package:san_aa/features/booking/domain/entity/booking_entity.dart';

abstract class BookingRepository {
  Future<Either<Failure, AvailabilityEntity?>> getWorkerAvailability(
    int workerId,
  );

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
  });
}
