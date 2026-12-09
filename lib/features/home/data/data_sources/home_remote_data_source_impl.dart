import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/core/api/api_endpoints.dart';
import 'package:san_aa/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:san_aa/features/home/data/models/category_model.dart';
import 'package:san_aa/features/home/data/models/offer_model.dart';
import 'package:san_aa/features/home/data/models/worker_model.dart';

@LazySingleton(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final Dio dio;
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  HomeRemoteDataSourceImpl({
    required this.dio,
    required this.firebaseAuth,
    required this.firestore,
  });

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

  @override
  Future<List<OfferModel>> getOffers() async {
    final response = await dio.get<List<dynamic>>(ApiEndpoints.offers);
    final items = response.data ?? const [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(OfferModel.fromJson)
        .where((o) => o.isActive)
        .toList()
      ..sort((a, b) => a.displayOrder.compareTo(b.displayOrder));
  }

  @override
  Future<List<WorkerModel>> getWorkers() async {
    final response = await dio.get<List<dynamic>>(ApiEndpoints.workers);
    final items = response.data ?? const [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(WorkerModel.fromJson)
        .toList()
      ..sort((a, b) => b.rate.compareTo(a.rate));
  }

  @override
  Future<String?> getCurrentUserName() async {
    try {
      final user = firebaseAuth.currentUser;
      if (user == null) return null;

      final doc = await firestore.collection('users').doc(user.uid).get();
      final data = doc.data();
      final firestoreName = (data?['fullName'] ?? data?['name'])
          ?.toString()
          .trim();
      if (firestoreName != null && firestoreName.isNotEmpty) {
        return firestoreName;
      }
      final displayName = user.displayName?.trim();
      return (displayName != null && displayName.isNotEmpty)
          ? displayName
          : null;
    } catch (_) {
      return firebaseAuth.currentUser?.displayName;
    }
  }
}
