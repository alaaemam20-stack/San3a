import 'package:san_aa/features/home/data/models/category_model.dart';
import 'package:san_aa/features/home/data/models/worker_model.dart';
import 'package:san_aa/features/services/data/models/service_model.dart';

abstract class ServicesRemoteDataSource {
  Future<ServiceModel?> getServiceByCategoryId(int categoryId);
  Future<List<WorkerModel>> getWorkers({int? categoryId});
  Future<List<CategoryModel>> getCategories();
}
