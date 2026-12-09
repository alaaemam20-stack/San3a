import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/core/failure/error_handler.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:san_aa/features/home/domain/repo/home_repository.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, HomeDataBundle>> getHomeData() async {
    try {
      final categoriesFuture = remoteDataSource.getCategories();
      final offersFuture = remoteDataSource.getOffers();
      final workersFuture = remoteDataSource.getWorkers();
      final userNameFuture = remoteDataSource.getCurrentUserName();

      final categories = await categoriesFuture;
      final offers = await offersFuture;
      final workers = await workersFuture;
      final userName = await userNameFuture;

      return Right(
        HomeDataBundle(
          categories: categories,
          offers: offers,
          workers: workers,
          userName: userName,
        ),
      );
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
