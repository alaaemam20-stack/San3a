import 'package:san_aa/features/booking/domain/entity/booking_entity.dart';

abstract class OrdersState {}

class OrdersInitial extends OrdersState {}

class OrdersLoading extends OrdersState {}

class OrdersLoaded extends OrdersState {
  final List<BookingEntity> currentOrders;
  final List<BookingEntity> previousOrders;
  final int selectedTab;

  OrdersLoaded({
    required this.currentOrders,
    required this.previousOrders,
    this.selectedTab = 0,
  });

  OrdersLoaded copyWith({int? selectedTab}) {
    return OrdersLoaded(
      currentOrders: currentOrders,
      previousOrders: previousOrders,
      selectedTab: selectedTab ?? this.selectedTab,
    );
  }
}

class OrdersError extends OrdersState {
  final String message;

  OrdersError(this.message);
}
