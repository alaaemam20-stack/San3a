abstract class ApiEndpoints {
  ApiEndpoints._();

  static const String categories = '/categories';
  static const String workers = '/workers';
  static const String services = '/services';
  static const String availability = '/availability';
  static const String offers = '/offers';
  static const String bookings = '/bookings';
  static const String notifications = '/notifications';
  static const String reviews = '/reviews';

  static String workerById(String id) => '$workers/$id';
  static String serviceById(String id) => '$services/$id';
  static String bookingById(String id) => '$bookings/$id';
  static String notificationById(String id) => '$notifications/$id';
}
