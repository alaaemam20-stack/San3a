import 'package:dartz/dartz.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/home/domain/entity/category_entity.dart';
import 'package:san_aa/features/home/domain/entity/worker_entity.dart';
import 'package:san_aa/features/services/domain/entity/service_entity.dart';

class ServiceDetailsBundle {
  final ServiceEntity? service;
  final List<WorkerEntity> topWorkers;

  const ServiceDetailsBundle({required this.service, required this.topWorkers});
}

class CraftsmenBundle {
  final List<CategoryEntity> categories;
  final List<WorkerEntity> workers;

  const CraftsmenBundle({required this.categories, required this.workers});
}

abstract class ServicesRepository {
  Future<Either<Failure, ServiceDetailsBundle>> getServiceDetails(
    int categoryId,
  );
  Future<Either<Failure, CraftsmenBundle>> getCraftsmenData();
}
