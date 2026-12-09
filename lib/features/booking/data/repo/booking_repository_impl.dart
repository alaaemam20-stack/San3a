import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/core/failure/error_handler.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/booking/data/data_sources/booking_remote_data_source.dart';
import 'package:san_aa/features/booking/data/models/booking_model.dart';
import 'package:san_aa/features/booking/domain/entity/availability_entity.dart';
import 'package:san_aa/features/booking/domain/entity/booking_entity.dart';
import 'package:san_aa/features/booking/domain/repo/booking_repository.dart';

@LazySingleton(as: BookingRepository)
class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDataSource remoteDataSource;

  BookingRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, AvailabilityEntity?>> getWorkerAvailability(
    int workerId,
  ) async {
    try {
      final availability = await remoteDataSource.getWorkerAvailability(
        workerId,
      );
      return Right(availability);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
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
    try {
      final nowIso = DateTime.now().toIso8601String();
      final booking = BookingModel(
        id: '',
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
        createdAt: nowIso,
        updatedAt: nowIso,
      );

      final created = await remoteDataSource.createBooking(
        booking: booking,
        appointmentText: appointmentText,
      );
      return Right(created);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
