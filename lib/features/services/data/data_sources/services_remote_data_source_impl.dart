import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/core/api/api_endpoints.dart';
import 'package:san_aa/features/home/data/models/category_model.dart';
import 'package:san_aa/features/home/data/models/worker_model.dart';
import 'package:san_aa/features/services/data/data_sources/services_remote_data_source.dart';
import 'package:san_aa/features/services/data/models/service_model.dart';

@LazySingleton(as: ServicesRemoteDataSource)
class ServicesRemoteDataSourceImpl implements ServicesRemoteDataSource {
  final Dio dio;

  ServicesRemoteDataSourceImpl(this.dio);

  @override
  Future<ServiceModel?> getServiceByCategoryId(int categoryId) async {
    final response = await dio.get<List<dynamic>>(
      ApiEndpoints.services,
      queryParameters: {'categoryId': categoryId},
    );
    final items = response.data ?? const [];
    if (items.isEmpty) return null;
    final first = items.first;
    if (first is Map<String, dynamic>) {
      return ServiceModel.fromJson(first);
    }
    return null;
  }

  @override
  Future<List<WorkerModel>> getWorkers({int? categoryId}) async {
    final response = await dio.get<List<dynamic>>(
      ApiEndpoints.workers,
      queryParameters: categoryId != null ? {'categoryId': categoryId} : null,
    );
    final items = response.data ?? const [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(WorkerModel.fromJson)
        .toList()
      ..sort((a, b) => b.rate.compareTo(a.rate));
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    final response = await dio.get<List<dynamic>>(ApiEndpoints.categories);
    final items = response.data ?? const [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(CategoryModel.fromJson)
        .where((c) => c.isActive)
        .toList()
      ..sort((a, b) => a.displayOrder.compareTo(b.displayOrder));
  }
}
