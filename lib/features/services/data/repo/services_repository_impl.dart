import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/core/failure/error_handler.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/services/data/data_sources/services_remote_data_source.dart';
import 'package:san_aa/features/services/domain/repo/services_repository.dart';

@LazySingleton(as: ServicesRepository)
class ServicesRepositoryImpl implements ServicesRepository {
  final ServicesRemoteDataSource remoteDataSource;

  ServicesRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, ServiceDetailsBundle>> getServiceDetails(
    int categoryId,
  ) async {
    try {
      final serviceFuture = remoteDataSource.getServiceByCategoryId(categoryId);
      final workersFuture = remoteDataSource.getWorkers(categoryId: categoryId);

      final service = await serviceFuture;
      final workers = await workersFuture;

      return Right(ServiceDetailsBundle(service: service, topWorkers: workers));
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, CraftsmenBundle>> getCraftsmenData() async {
    try {
      final categoriesFuture = remoteDataSource.getCategories();
      final workersFuture = remoteDataSource.getWorkers();

      final categories = await categoriesFuture;
      final workers = await workersFuture;

      return Right(CraftsmenBundle(categories: categories, workers: workers));
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
