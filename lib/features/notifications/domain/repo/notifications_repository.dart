import 'package:dartz/dartz.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/notifications/domain/entity/notification_entity.dart';

abstract class NotificationsRepository {
  Future<Either<Failure, List<NotificationEntity>>> getNotifications();
  Future<Either<Failure, void>> markAsRead(String notificationId);
  Future<Either<Failure, void>> submitReview({
    required String bookingId,
    required int workerId,
    required int rating,
    required String comment,
  });
}
