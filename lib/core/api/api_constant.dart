import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract class ApiConstant {
  ApiConstant._();

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  static String get baseUrl {
    final envUrl = dotenv.isInitialized
        ? (dotenv.maybeGet('API_BASE_URL')?.trim() ?? '')
        : '';

    if (kIsWeb) {
      final webUrl = dotenv.isInitialized
          ? (dotenv.maybeGet('API_BASE_URL_WEB')?.trim() ?? '')
          : '';
      if (webUrl.isNotEmpty) {
        return _stripTrailingSlash(webUrl);
      }
      if (envUrl.contains('10.0.2.2')) {
        return _stripTrailingSlash(envUrl.replaceAll('10.0.2.2', 'localhost'));
      }
    }

    return _stripTrailingSlash(envUrl);
  }

  static String _stripTrailingSlash(String url) {
    if (url.endsWith('/')) {
      return url.substring(0, url.length - 1);
    }
    return url;
  }
}
