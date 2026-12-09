import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/core/api/api_endpoints.dart';
import 'package:san_aa/features/booking/data/models/booking_model.dart';
import 'package:san_aa/features/orders/data/data_sources/orders_remote_data_source.dart';

@LazySingleton(as: OrdersRemoteDataSource)
class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  final Dio dio;

  OrdersRemoteDataSourceImpl(this.dio);

  @override
  Future<List<BookingModel>> getBookings() async {
    final response = await dio.get<List<dynamic>>(ApiEndpoints.bookings);
    final items = response.data ?? const [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(BookingModel.fromJson)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }
}
