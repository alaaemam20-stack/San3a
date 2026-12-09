class BookingEntity {
  final String id;
  final int workerId;
  final String workerName;
  final String workerJob;
  final String workerAvatar;
  final int? categoryId;
  final String serviceName;
  final String date;
  final String time;
  final int price;
  final String status;
  final String createdAt;
  final String updatedAt;
  final String? acceptedAt;
  final String? completedAt;
  final String? cancelledAt;

  const BookingEntity({
    required this.id,
    required this.workerId,
    required this.workerName,
    required this.workerJob,
    required this.workerAvatar,
    this.categoryId,
    required this.serviceName,
    required this.date,
    required this.time,
    required this.price,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.acceptedAt,
    this.completedAt,
    this.cancelledAt,
  });
}
