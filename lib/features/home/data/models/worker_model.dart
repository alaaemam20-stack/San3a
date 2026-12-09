import 'package:san_aa/features/home/domain/entity/worker_entity.dart';

class WorkerModel extends WorkerEntity {
  const WorkerModel({
    required super.id,
    required super.name,
    required super.avatar,
    required super.job,
    required super.address,
    required super.rate,
    required super.mission,
    required super.price,
    super.categoryId,
    required super.reviewsCount,
    required super.completedJobsCount,
    required super.isVerified,
  });

  factory WorkerModel.fromJson(Map<String, dynamic> json) {
    final rawCategoryId = json['categoryId'];
    final int? parsedCategoryId = rawCategoryId is num
        ? rawCategoryId.toInt()
        : int.tryParse(rawCategoryId?.toString() ?? '');

    return WorkerModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      avatar: json['avatar']?.toString() ?? '',
      job: json['job']?.toString() ?? '',
      address: json['address']?.toString() ?? '',
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0,
      mission: json['mission']?.toString() ?? '',
      price: (json['price'] as num?)?.toInt() ?? 0,
      categoryId: parsedCategoryId,
      reviewsCount: (json['reviewsCount'] as num?)?.toInt() ?? 0,
      completedJobsCount: (json['completedJobsCount'] as num?)?.toInt() ?? 0,
      isVerified: json['isVerified'] == true,
    );
  }
}
