import 'package:san_aa/features/booking/domain/entity/booking_entity.dart';

class BookingModel extends BookingEntity {
  const BookingModel({
    required super.id,
    required super.workerId,
    required super.workerName,
    required super.workerJob,
    required super.workerAvatar,
    super.categoryId,
    required super.serviceName,
    required super.date,
    required super.time,
    required super.price,
    required super.status,
    required super.createdAt,
    required super.updatedAt,
    super.acceptedAt,
    super.completedAt,
    super.cancelledAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    final rawCategoryId = json['categoryId'];
    final int? parsedCategoryId = rawCategoryId is num
        ? rawCategoryId.toInt()
        : int.tryParse(rawCategoryId?.toString() ?? '');

    return BookingModel(
      id: json['id']?.toString() ?? '',
      workerId: (json['workerId'] as num?)?.toInt() ?? 0,
      workerName: json['workerName']?.toString() ?? '',
      workerJob: json['workerJob']?.toString() ?? '',
      workerAvatar: json['workerAvatar']?.toString() ?? '',
      categoryId: parsedCategoryId,
      serviceName: json['serviceName']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      time: json['time']?.toString() ?? '',
      price: (json['price'] as num?)?.toInt() ?? 0,
      status: json['status']?.toString() ?? 'pending',
      createdAt: json['createdAt']?.toString() ?? '',
      updatedAt: json['updatedAt']?.toString() ?? '',
      acceptedAt: json['acceptedAt']?.toString(),
      completedAt: json['completedAt']?.toString(),
      cancelledAt: json['cancelledAt']?.toString(),
    );
  }

  Map<String, dynamic> toCreateJson() {
    return {
      'workerId': workerId,
      'workerName': workerName,
      'workerJob': workerJob,
      'workerAvatar': workerAvatar,
      'categoryId': categoryId,
      'serviceName': serviceName,
      'date': date,
      'time': time,
      'price': price,
      'status': status,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'acceptedAt': acceptedAt,
      'completedAt': completedAt,
      'cancelledAt': cancelledAt,
    };
  }
}
