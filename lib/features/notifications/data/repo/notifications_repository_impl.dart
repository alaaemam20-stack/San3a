import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/core/failure/error_handler.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/notifications/data/data_sources/notifications_remote_data_source.dart';
import 'package:san_aa/features/notifications/domain/entity/notification_entity.dart';
import 'package:san_aa/features/notifications/domain/repo/notifications_repository.dart';

@LazySingleton(as: NotificationsRepository)
class NotificationsRepositoryImpl implements NotificationsRepository {
  final NotificationsRemoteDataSource remoteDataSource;

  NotificationsRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications() async {
    try {
      final list = await remoteDataSource.getNotifications();
      return Right(list);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> markAsRead(String notificationId) async {
    try {
      await remoteDataSource.markAsRead(notificationId);
      return const Right(null);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> submitReview({
    required String bookingId,
    required int workerId,
    required int rating,
    required String comment,
  }) async {
    try {
      await remoteDataSource.submitReview(
        bookingId: bookingId,
        workerId: workerId,
        rating: rating,
        comment: comment,
      );
      return const Right(null);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
