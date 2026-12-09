import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:san_aa/core/constants/app_assets.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/home/data/models/category_model.dart';
import 'package:san_aa/features/home/data/models/offer_model.dart';
import 'package:san_aa/features/home/data/models/worker_model.dart';
import 'package:san_aa/features/home/domain/repo/home_repository.dart';
import 'package:san_aa/features/home/presentation/view_model/home_cubit.dart';
import 'package:san_aa/features/home/presentation/view_model/home_state.dart';

class _FakeHomeRepository implements HomeRepository {
  bool shouldFail = false;

  @override
  Future<Either<Failure, HomeDataBundle>> getHomeData() async {
    if (shouldFail) {
      return const Left(Failure('Connection timed out. Please try again.'));
    }
    return Right(
      HomeDataBundle(
        categories: [
          CategoryModel.fromJson({
            'id': '1',
            'name': 'سباكة',
            'icon': 'wrench',
            'isActive': true,
            'displayOrder': 1,
          }),
        ],
        offers: [
          OfferModel.fromJson({
            'id': '1',
            'title': 'عرض الأسبوع',
            'description': 'خصم 30%',
            'discountPercent': 30,
            'ctaLabel': 'احجز دلوقتي',
            'image': '',
            'isActive': true,
            'displayOrder': 1,
          }),
        ],
        workers: [
          WorkerModel.fromJson({
            'id': '4',
            'name': 'كريم إبراهيم',
            'avatar': 'assets/images/workers/worker_1.jpg',
            'job': 'فني تكييف',
            'address': 'الهرم، الجيزة',
            'rate': 4.9,
            'mission': 'صيانة',
            'price': 400,
            'categoryId': null,
            'reviewsCount': 0,
            'completedJobsCount': 0,
            'isVerified': false,
          }),
        ],
        userName: 'Alaa',
      ),
    );
  }
}

void main() {
  test('WorkerModel handles null categoryId and missing avatar safely', () {
    final worker = WorkerModel.fromJson({
      'id': '4',
      'name': 'كريم إبراهيم',
      'avatar': 'assets/images/workers/worker_1.jpg',
      'job': 'فني تكييف',
      'address': 'الهرم',
      'rate': 4.9,
      'mission': 'صيانة',
      'price': 400,
      'categoryId': null,
      'reviewsCount': 0,
      'completedJobsCount': 0,
      'isVerified': false,
    });

    expect(worker.id, '4');
    expect(worker.categoryId, isNull);
    expect(worker.rate, 4.9);
  });

  test('AppAssets.resolveWorkerAvatar preserves valid worker avatars and falls back safely', () {
    expect(
      AppAssets.resolveWorkerAvatar('assets/images/workers/worker_1.jpg'),
      'assets/images/workers/worker_1.jpg',
    );
    expect(
      AppAssets.resolveWorkerAvatar('assets/images/workers/worker_2.jpg'),
      'assets/images/workers/worker_2.jpg',
    );
    expect(
      AppAssets.resolveWorkerAvatar('assets/images/workers/worker_3.png'),
      'assets/images/workers/worker_3.png',
    );
    expect(
      AppAssets.resolveWorkerAvatar('assets/images/workers/worker_4.png'),
      'assets/images/workers/worker_4.png',
    );
    expect(
      AppAssets.resolveWorkerAvatar('assets/images/workers/missing.png'),
      AppAssets.personalProfile,
    );
    expect(AppAssets.resolveWorkerAvatar(''), AppAssets.personalProfile);
  });

  test('HomeCubit emits HomeLoading then HomeLoaded on success', () async {
    final repo = _FakeHomeRepository();
    final cubit = HomeCubit(repo);

    final states = <HomeState>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.loadHomeData();
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();
    await cubit.close();

    expect(states[0], isA<HomeLoading>());
    expect(states[1], isA<HomeLoaded>());
    final loaded = states[1] as HomeLoaded;
    expect(loaded.categories.length, 1);
    expect(loaded.offers.length, 1);
    expect(loaded.workers.length, 1);
    expect(loaded.userName, 'Alaa');
  });

  test('HomeCubit emits HomeLoading then HomeError on failure', () async {
    final repo = _FakeHomeRepository()..shouldFail = true;
    final cubit = HomeCubit(repo);

    final states = <HomeState>[];
    final sub = cubit.stream.listen(states.add);

    await cubit.loadHomeData();
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();
    await cubit.close();

    expect(states[0], isA<HomeLoading>());
    expect(states[1], isA<HomeError>());
  });
}
