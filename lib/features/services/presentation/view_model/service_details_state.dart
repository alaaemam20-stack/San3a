import 'package:san_aa/features/home/domain/entity/worker_entity.dart';
import 'package:san_aa/features/services/domain/entity/service_entity.dart';

abstract class ServiceDetailsState {}

class ServiceDetailsInitial extends ServiceDetailsState {}

class ServiceDetailsLoading extends ServiceDetailsState {}

class ServiceDetailsLoaded extends ServiceDetailsState {
  final ServiceEntity? service;
  final List<WorkerEntity> topWorkers;

  ServiceDetailsLoaded({required this.service, required this.topWorkers});
}

class ServiceDetailsError extends ServiceDetailsState {
  final String message;

  ServiceDetailsError(this.message);
}
