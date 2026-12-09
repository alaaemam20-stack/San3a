import 'package:san_aa/features/notifications/domain/entity/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required super.id,
    required super.title,
    required super.message,
    required super.type,
    required super.bookingId,
    required super.workerId,
    required super.workerName,
    required super.workerAvatar,
    required super.actionLabel,
    required super.appointmentText,
    required super.isRead,
    required super.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      message: json['message']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
      bookingId: json['bookingId']?.toString() ?? '',
      workerId: (json['workerId'] as num?)?.toInt() ?? 0,
      workerName: json['workerName']?.toString() ?? '',
      workerAvatar: json['workerAvatar']?.toString() ?? '',
      actionLabel: json['actionLabel']?.toString() ?? '',
      appointmentText: json['appointmentText']?.toString() ?? '',
      isRead: json['isRead'] == true,
      createdAt: json['createdAt']?.toString() ?? '',
    );
  }
}
