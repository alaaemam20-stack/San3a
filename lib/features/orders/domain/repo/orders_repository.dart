import 'package:dartz/dartz.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/booking/domain/entity/booking_entity.dart';

abstract class OrdersRepository {
  Future<Either<Failure, List<BookingEntity>>> getBookings();
}
