import 'package:san_aa/features/home/data/models/category_model.dart';
import 'package:san_aa/features/home/data/models/offer_model.dart';
import 'package:san_aa/features/home/data/models/worker_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<CategoryModel>> getCategories();
  Future<List<OfferModel>> getOffers();
  Future<List<WorkerModel>> getWorkers();
  Future<String?> getCurrentUserName();
}
