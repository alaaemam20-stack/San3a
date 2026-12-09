class NotificationEntity {
  final String id;
  final String title;
  final String message;
  final String type;
  final String bookingId;
  final int workerId;
  final String workerName;
  final String workerAvatar;
  final String actionLabel;
  final String appointmentText;
  final bool isRead;
  final String createdAt;

  const NotificationEntity({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.bookingId,
    required this.workerId,
    required this.workerName,
    required this.workerAvatar,
    required this.actionLabel,
    required this.appointmentText,
    required this.isRead,
    required this.createdAt,
  });

  NotificationEntity copyWith({bool? isRead}) {
    return NotificationEntity(
      id: id,
      title: title,
      message: message,
      type: type,
      bookingId: bookingId,
      workerId: workerId,
      workerName: workerName,
      workerAvatar: workerAvatar,
      actionLabel: actionLabel,
      appointmentText: appointmentText,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt,
    );
  }
}
