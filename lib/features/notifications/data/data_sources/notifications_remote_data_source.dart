import 'package:san_aa/features/notifications/data/models/notification_model.dart';

abstract class NotificationsRemoteDataSource {
  Future<List<NotificationModel>> getNotifications();
  Future<void> markAsRead(String notificationId);
  Future<void> submitReview({
    required String bookingId,
    required int workerId,
    required int rating,
    required String comment,
  });
}
