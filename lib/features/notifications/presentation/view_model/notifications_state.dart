import 'package:san_aa/features/notifications/domain/entity/notification_entity.dart';

abstract class NotificationsState {}

class NotificationsInitial extends NotificationsState {}

class NotificationsLoading extends NotificationsState {}

class NotificationsLoaded extends NotificationsState {
  final List<NotificationEntity> notifications;

  NotificationsLoaded(this.notifications);

  int get unreadCount => notifications.where((n) => !n.isRead).length;
}

class NotificationsReviewSubmitted extends NotificationsState {}

class NotificationsError extends NotificationsState {
  final String message;

  NotificationsError(this.message);
}
