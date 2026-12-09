import 'package:san_aa/features/home/domain/entity/category_entity.dart';
import 'package:san_aa/features/home/domain/entity/offer_entity.dart';
import 'package:san_aa/features/home/domain/entity/worker_entity.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<CategoryEntity> categories;
  final List<OfferEntity> offers;
  final List<WorkerEntity> workers;
  final String? userName;

  HomeLoaded({
    required this.categories,
    required this.offers,
    required this.workers,
    this.userName,
  });
}

class HomeError extends HomeState {
  final String message;

  HomeError(this.message);
}
