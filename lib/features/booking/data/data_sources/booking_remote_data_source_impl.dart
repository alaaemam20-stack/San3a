import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/core/api/api_endpoints.dart';
import 'package:san_aa/features/booking/data/data_sources/booking_remote_data_source.dart';
import 'package:san_aa/features/booking/data/models/availability_model.dart';
import 'package:san_aa/features/booking/data/models/booking_model.dart';

@LazySingleton(as: BookingRemoteDataSource)
class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  final Dio dio;

  BookingRemoteDataSourceImpl(this.dio);

  @override
  Future<AvailabilityModel?> getWorkerAvailability(int workerId) async {
    final response = await dio.get<List<dynamic>>(
      ApiEndpoints.availability,
      queryParameters: {'workerId': workerId},
    );
    final items = response.data ?? const [];
    if (items.isEmpty) return null;
    final first = items.first;
    if (first is Map<String, dynamic>) {
      return AvailabilityModel.fromJson(first);
    }
    return null;
  }

  @override
  Future<BookingModel> createBooking({
    required BookingModel booking,
    required String appointmentText,
  }) async {
    final bookingResponse = await dio.post<Map<String, dynamic>>(
      ApiEndpoints.bookings,
      data: booking.toCreateJson(),
    );

    final createdData = bookingResponse.data ?? booking.toCreateJson();
    final createdBooking = BookingModel.fromJson(createdData);

    await dio.post<Map<String, dynamic>>(
      ApiEndpoints.notifications,
      data: {
        'title': 'تم إنشاء الحجز',
        'message':
            'تم استلام طلب حجزك مع ${createdBooking.workerName}، وهنبلغك أول ما يتم قبول الحجز.',
        'type': 'bookingCreated',
        'bookingId': createdBooking.id,
        'workerId': createdBooking.workerId,
        'workerName': createdBooking.workerName,
        'workerAvatar': createdBooking.workerAvatar,
        'actionLabel': 'عرض الحجز',
        'appointmentText': appointmentText,
        'isRead': false,
        'createdAt': createdBooking.createdAt,
      },
    );

    return createdBooking;
  }
}
