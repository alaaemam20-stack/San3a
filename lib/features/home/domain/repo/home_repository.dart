import 'package:dartz/dartz.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/home/domain/entity/category_entity.dart';
import 'package:san_aa/features/home/domain/entity/offer_entity.dart';
import 'package:san_aa/features/home/domain/entity/worker_entity.dart';

class HomeDataBundle {
  final List<CategoryEntity> categories;
  final List<OfferEntity> offers;
  final List<WorkerEntity> workers;
  final String? userName;

  const HomeDataBundle({
    required this.categories,
    required this.offers,
    required this.workers,
    this.userName,
  });
}

abstract class HomeRepository {
  Future<Either<Failure, HomeDataBundle>> getHomeData();
}
