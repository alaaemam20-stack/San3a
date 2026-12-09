import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/features/notifications/domain/entity/notification_entity.dart';
import 'package:san_aa/features/notifications/domain/repo/notifications_repository.dart';
import 'package:san_aa/features/notifications/presentation/view_model/notifications_state.dart';

@injectable
class NotificationsCubit extends Cubit<NotificationsState> {
  final NotificationsRepository repository;

  List<NotificationEntity> _items = const [];

  NotificationsCubit(this.repository) : super(NotificationsInitial());

  Future<void> loadNotifications() async {
    emit(NotificationsLoading());

    final result = await repository.getNotifications();
    if (isClosed) return;

    result.fold((failure) => emit(NotificationsError(failure.message)), (list) {
      _items = list;
      emit(NotificationsLoaded(_items));
    });
  }

  Future<void> markAsRead(String id) async {
    final index = _items.indexWhere((n) => n.id == id);
    if (index == -1 || _items[index].isRead) return;

    _items = [
      for (int i = 0; i < _items.length; i++)
        if (i == index) _items[i].copyWith(isRead: true) else _items[i],
    ];
    emit(NotificationsLoaded(_items));

    await repository.markAsRead(id);
  }

  Future<void> markAllAsRead() async {
    final unreadIds = _items.where((n) => !n.isRead).map((n) => n.id).toList();
    if (unreadIds.isEmpty) return;

    _items = _items.map((n) => n.copyWith(isRead: true)).toList();
    emit(NotificationsLoaded(_items));

    for (final id in unreadIds) {
      await repository.markAsRead(id);
    }
  }

  Future<void> submitReview({
    required String bookingId,
    required int workerId,
    required int rating,
    required String comment,
  }) async {
    final result = await repository.submitReview(
      bookingId: bookingId,
      workerId: workerId,
      rating: rating,
      comment: comment,
    );
    if (isClosed) return;

    result.fold((failure) => emit(NotificationsError(failure.message)), (_) {
      emit(NotificationsReviewSubmitted());
      emit(NotificationsLoaded(_items));
    });
  }
}
