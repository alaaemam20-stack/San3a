class WorkerEntity {
  final String id;
  final String name;
  final String avatar;
  final String job;
  final String address;
  final double rate;
  final String mission;
  final int price;
  final int? categoryId;
  final int reviewsCount;
  final int completedJobsCount;
  final bool isVerified;

  const WorkerEntity({
    required this.id,
    required this.name,
    required this.avatar,
    required this.job,
    required this.address,
    required this.rate,
    required this.mission,
    required this.price,
    this.categoryId,
    required this.reviewsCount,
    required this.completedJobsCount,
    required this.isVerified,
  });
}
