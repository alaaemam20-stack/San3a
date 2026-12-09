import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/features/booking/domain/entity/booking_entity.dart';
import 'package:san_aa/features/orders/domain/repo/orders_repository.dart';
import 'package:san_aa/features/orders/presentation/view_model/orders_state.dart';

@injectable
class OrdersCubit extends Cubit<OrdersState> {
  final OrdersRepository repository;

  OrdersLoaded? _lastLoaded;

  OrdersCubit(this.repository) : super(OrdersInitial());

  Future<void> loadOrders() async {
    emit(OrdersLoading());

    final result = await repository.getBookings();
    if (isClosed) return;

    result.fold((failure) => emit(OrdersError(failure.message)), (bookings) {
      final current = <BookingEntity>[];
      final previous = <BookingEntity>[];

      for (final booking in bookings) {
        final status = booking.status.toLowerCase().trim();
        if (status == 'completed' ||
            status == 'cancelled' ||
            status == 'canceled') {
          previous.add(booking);
        } else {
          current.add(booking);
        }
      }

      final selectedTab = _lastLoaded?.selectedTab ?? 0;
      _lastLoaded = OrdersLoaded(
        currentOrders: current,
        previousOrders: previous,
        selectedTab: selectedTab,
      );
      emit(_lastLoaded!);
    });
  }

  void selectTab(int index) {
    final current = _lastLoaded;
    if (current == null || (index != 0 && index != 1)) return;
    _lastLoaded = current.copyWith(selectedTab: index);
    emit(_lastLoaded!);
  }
}
