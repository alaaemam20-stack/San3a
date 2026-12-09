import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/core/api/api_endpoints.dart';
import 'package:san_aa/features/notifications/data/data_sources/notifications_remote_data_source.dart';
import 'package:san_aa/features/notifications/data/models/notification_model.dart';

@LazySingleton(as: NotificationsRemoteDataSource)
class NotificationsRemoteDataSourceImpl
    implements NotificationsRemoteDataSource {
  final Dio dio;

  NotificationsRemoteDataSourceImpl(this.dio);

  @override
  Future<List<NotificationModel>> getNotifications() async {
    final response = await dio.get<List<dynamic>>(ApiEndpoints.notifications);
    final items = response.data ?? const [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(NotificationModel.fromJson)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    await dio.patch<Map<String, dynamic>>(
      ApiEndpoints.notificationById(notificationId),
      data: {'isRead': true},
    );
  }

  @override
  Future<void> submitReview({
    required String bookingId,
    required int workerId,
    required int rating,
    required String comment,
  }) async {
    await dio.post<Map<String, dynamic>>(
      ApiEndpoints.reviews,
      data: {
        'bookingId': bookingId,
        'workerId': workerId,
        'rating': rating,
        'comment': comment,
        'createdAt': DateTime.now().toIso8601String(),
      },
    );
  }
}
