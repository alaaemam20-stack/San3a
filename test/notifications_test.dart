import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:san_aa/core/failure/failure.dart';
import 'package:san_aa/features/notifications/data/models/notification_model.dart';
import 'package:san_aa/features/notifications/domain/entity/notification_entity.dart';
import 'package:san_aa/features/notifications/domain/repo/notifications_repository.dart';
import 'package:san_aa/features/notifications/presentation/view_model/notifications_cubit.dart';
import 'package:san_aa/features/notifications/presentation/view_model/notifications_state.dart';

class _FakeNotificationsRepository implements NotificationsRepository {
  final List<String> markedIds = [];
  bool reviewSubmitted = false;

  @override
  Future<Either<Failure, List<NotificationEntity>>> getNotifications() async {
    return Right([
      NotificationModel.fromJson({
        'id': '2',
        'title': 'تم إنهاء الخدمة',
        'message': 'أحمد محمد خلّص الخدمة.',
        'type': 'workCompleted',
        'bookingId': '2',
        'workerId': 1,
        'workerName': 'أحمد محمد',
        'workerAvatar': '',
        'actionLabel': 'قيّم الخدمة',
        'appointmentText': '25 نوفمبر 2026 - 11:00 ص',
        'isRead': false,
        'createdAt': '2026-11-25T13:00:00+02:00',
      }),
      NotificationModel.fromJson({
        'id': '3',
        'title': 'تم قبول طلبك',
        'message': 'برعي وافق على طلبك.',
        'type': 'bookingAccepted',
        'bookingId': '1',
        'workerId': 2,
        'workerName': 'برعي عبد الستار',
        'workerAvatar': '',
        'actionLabel': 'عرض الحجز',
        'appointmentText': 'الأربعاء ٢٨ - ٩:٠٠ ص',
        'isRead': true,
        'createdAt': '2026-11-21T12:00:00+02:00',
      }),
    ]);
  }

  @override
  Future<Either<Failure, void>> markAsRead(String notificationId) async {
    markedIds.add(notificationId);
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> submitReview({
    required String bookingId,
    required int workerId,
    required int rating,
    required String comment,
  }) async {
    reviewSubmitted = true;
    return const Right(null);
  }
}

void main() {
  test('NotificationsCubit loads, marks read, and submits review', () async {
    final repo = _FakeNotificationsRepository();
    final cubit = NotificationsCubit(repo);

    await cubit.loadNotifications();
    var loaded = cubit.state as NotificationsLoaded;
    expect(loaded.notifications.length, 2);
    expect(loaded.unreadCount, 1);

    await cubit.markAllAsRead();
    loaded = cubit.state as NotificationsLoaded;
    expect(loaded.unreadCount, 0);
    expect(repo.markedIds, ['2']);

    await cubit.submitReview(
      bookingId: '2',
      workerId: 1,
      rating: 5,
      comment: 'ممتاز',
    );
    expect(repo.reviewSubmitted, true);

    await cubit.close();
  });
}
