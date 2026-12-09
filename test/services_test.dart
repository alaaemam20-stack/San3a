import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/home/domain/entity/category_entity.dart';
import 'package:san_aa/features/home/domain/entity/worker_entity.dart';
import 'package:san_aa/features/services/data/models/service_model.dart';
import 'package:san_aa/features/services/domain/repo/services_repository.dart';
import 'package:san_aa/features/services/presentation/view_model/craftsmen_cubit.dart';
import 'package:san_aa/features/services/presentation/view_model/craftsmen_state.dart';
import 'package:san_aa/features/services/presentation/view_model/service_details_cubit.dart';
import 'package:san_aa/features/services/presentation/view_model/service_details_state.dart';

class _FakeServicesRepository implements ServicesRepository {
  bool shouldFail = false;

  static const _categories = [
    CategoryEntity(
      id: '1',
      name: 'سباكة',
      icon: 'wrench',
      isActive: true,
      displayOrder: 1,
    ),
    CategoryEntity(
      id: '2',
      name: 'كهرباء',
      icon: 'zap',
      isActive: true,
      displayOrder: 2,
    ),
  ];

  static const _workers = [
    WorkerEntity(
      id: '1',
      name: 'أحمد محمد',
      avatar: '',
      job: 'سباك',
      address: 'مدينة نصر',
      rate: 4.8,
      mission: 'إصلاح تسربات',
      price: 200,
      categoryId: 1,
      reviewsCount: 0,
      completedJobsCount: 0,
      isVerified: false,
    ),
    WorkerEntity(
      id: '2',
      name: 'محمد علي',
      avatar: '',
      job: 'كهربائي',
      address: 'المعادي',
      rate: 4.7,
      mission: 'أعطال كهرباء',
      price: 250,
      categoryId: 2,
      reviewsCount: 0,
      completedJobsCount: 0,
      isVerified: false,
    ),
    WorkerEntity(
      id: '4',
      name: 'كريم إبراهيم',
      avatar: '',
      job: 'فني تكييف',
      address: 'الهرم',
      rate: 4.9,
      mission: 'صيانة تكييف',
      price: 400,
      categoryId: null,
      reviewsCount: 0,
      completedJobsCount: 0,
      isVerified: false,
    ),
  ];

  @override
  Future<Either<Failure, CraftsmenBundle>> getCraftsmenData() async {
    if (shouldFail) {
      return const Left(Failure('Network error'));
    }
    return const Right(
      CraftsmenBundle(categories: _categories, workers: _workers),
    );
  }

  @override
  Future<Either<Failure, ServiceDetailsBundle>> getServiceDetails(
    int categoryId,
  ) async {
    if (shouldFail) {
      return const Left(Failure('Network error'));
    }
    final service = ServiceModel.fromJson({
      'id': '2',
      'categoryId': 2,
      'name': 'خدمة الكهرباء',
      'tagline': 'نور بيتك',
      'description': 'وصف الخدمة',
      'costNote': 'حسب العطل',
      'heroImage': '',
      'includedServices': [
        {
          'id': '1',
          'name': 'المفاتيح',
          'description': 'تركيب وتغيير',
          'displayOrder': 1,
        },
      ],
    });
    return Right(
      ServiceDetailsBundle(
        service: service,
        topWorkers: _workers.where((w) => w.categoryId == categoryId).toList(),
      ),
    );
  }
}

void main() {
  test('ServiceModel parses nested includedServices in displayOrder', () {
    final model = ServiceModel.fromJson({
      'id': '1',
      'categoryId': 1,
      'name': 'خدمة السباكة',
      'tagline': 'سباكة بيتك',
      'description': 'وصف',
      'costNote': 'ملاحظة',
      'heroImage': '',
      'includedServices': [
        {'id': '2', 'name': 'الثاني', 'description': 'ب', 'displayOrder': 2},
        {'id': '1', 'name': 'الأول', 'description': 'أ', 'displayOrder': 1},
      ],
    });

    expect(model.includedServices.length, 2);
    expect(model.includedServices.first.name, 'الأول');
    expect(model.heroImage, '');
  });

  test('ServiceDetailsCubit emits Loaded with topWorkers', () async {
    final cubit = ServiceDetailsCubit(_FakeServicesRepository());
    await cubit.loadServiceDetails(2);

    expect(cubit.state, isA<ServiceDetailsLoaded>());
    final loaded = cubit.state as ServiceDetailsLoaded;
    expect(loaded.service?.name, 'خدمة الكهرباء');
    expect(loaded.topWorkers.length, 1);
    expect(loaded.topWorkers.first.name, 'محمد علي');
    await cubit.close();
  });

  test('CraftsmenCubit filters by category, search query, and sort', () async {
    final cubit = CraftsmenCubit(_FakeServicesRepository());
    await cubit.loadCraftsmen();

    var loaded = cubit.state as CraftsmenLoaded;
    expect(loaded.filteredWorkers.length, 3);

    cubit.selectCategory(2);
    loaded = cubit.state as CraftsmenLoaded;
    expect(loaded.filteredWorkers.length, 1);
    expect(loaded.filteredWorkers.first.name, 'محمد علي');

    cubit.selectCategory(null);
    cubit.updateSearchQuery('تكييف');
    loaded = cubit.state as CraftsmenLoaded;
    expect(loaded.filteredWorkers.length, 1);
    expect(loaded.filteredWorkers.first.name, 'كريم إبراهيم');

    cubit.updateSearchQuery('');
    cubit.updateSortOption(CraftsmenSortOption.lowestPrice);
    loaded = cubit.state as CraftsmenLoaded;
    expect(loaded.filteredWorkers.first.price, 200);

    await cubit.close();
  });
}
