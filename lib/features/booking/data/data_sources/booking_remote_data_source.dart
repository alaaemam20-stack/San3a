import 'package:san_aa/features/booking/data/models/availability_model.dart';
import 'package:san_aa/features/booking/data/models/booking_model.dart';

abstract class BookingRemoteDataSource {
  Future<AvailabilityModel?> getWorkerAvailability(int workerId);
  Future<BookingModel> createBooking({
    required BookingModel booking,
    required String appointmentText,
  });
}
