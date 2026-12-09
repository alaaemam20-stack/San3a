import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:san_aa/core/api/api_constant.dart';
import 'package:san_aa/core/api/api_endpoints.dart';

void main() {
  test('ApiConstant reads API_BASE_URL and strips trailing slash', () {
    dotenv.loadFromString(envString: 'API_BASE_URL=http://10.0.2.2:3000/');
    expect(ApiConstant.baseUrl, 'http://10.0.2.2:3000');
  });

  test('ApiEndpoints match mock_backend/db.json resources', () {
    expect(ApiEndpoints.categories, '/categories');
    expect(ApiEndpoints.workers, '/workers');
    expect(ApiEndpoints.services, '/services');
    expect(ApiEndpoints.availability, '/availability');
    expect(ApiEndpoints.offers, '/offers');
    expect(ApiEndpoints.bookings, '/bookings');
    expect(ApiEndpoints.notifications, '/notifications');
    expect(ApiEndpoints.reviews, '/reviews');
    expect(ApiEndpoints.workerById('1'), '/workers/1');
  });
}
