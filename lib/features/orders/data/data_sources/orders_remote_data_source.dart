import 'package:san_aa/features/booking/data/models/booking_model.dart';

abstract class OrdersRemoteDataSource {
  Future<List<BookingModel>> getBookings();
}
