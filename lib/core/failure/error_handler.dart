
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import 'failure.dart';

abstract class ErrorHandler {
  ErrorHandler._();

  static Failure handle(Object error) {
    if (error is FirebaseAuthException) {
      return _handleFirebaseAuthError(error);
    }

    if (error is FirebaseException) {
      return _handleFirebaseError(error);
    }

    if (error is DioException) {
      return _handleDioError(error);
    }

    return const Failure(
      'Something went wrong. Please try again.',
    );
  }

  // Firebase Authentication Errors
  static Failure _handleFirebaseAuthError(
    FirebaseAuthException exception,
  ) {
    switch (exception.code) {
      case 'invalid-email':
        return const Failure('Please enter a valid email address.');

      case 'user-not-found':
        return const Failure('No account found with this email.');

      case 'wrong-password':
        return const Failure('Incorrect password.');

      case 'invalid-credential':
        return const Failure('Invalid email or password.');

      case 'email-already-in-use':
        return const Failure('This email is already registered.');

      case 'weak-password':
        return const Failure('Password is too weak.');

      case 'too-many-requests':
        return const Failure('Too many attempts. Please try again later.');

      case 'network-request-failed':
        return const Failure('Please check your internet connection.');

      case 'user-disabled':
        return const Failure('This account has been disabled.');

      case 'operation-not-allowed':
        return const Failure('This authentication method is not enabled.');

      default:
        return const Failure('Authentication failed. Please try again.');
    }
  }

  // Other Firebase Errors
  static Failure _handleFirebaseError(
    FirebaseException exception,
  ) {
    switch (exception.code) {
      case 'permission-denied':
        return const Failure(
          'You do not have permission to perform this action.',
        );

      case 'unavailable':
        return const Failure('Service is currently unavailable.');

      case 'not-found':
        return const Failure('Requested resource was not found.');

      default:
        return const Failure('Something went wrong. Please try again.');
    }
  }

  // Dio / API Errors
  static Failure _handleDioError(DioException exception) {
    final statusCode = exception.response?.statusCode;

    final serverMessage = _getServerMessage(
      exception.response?.data,
    );

    if (exception.type == DioExceptionType.connectionTimeout ||
        exception.type == DioExceptionType.sendTimeout ||
        exception.type == DioExceptionType.receiveTimeout) {
      return const Failure('Connection timed out. Please try again.');
    }

    if (exception.type == DioExceptionType.connectionError) {
      return const Failure('Please check your internet connection.');
    }

    switch (statusCode) {
      case 400:
      case 422:
        return Failure(
          serverMessage ?? 'Invalid data. Please check your information.',
        );

      case 401:
        return const Failure('Your session has expired. Please login again.');

      case 403:
        return const Failure(
          'You do not have permission to perform this action.',
        );

      case 404:
        return const Failure('Requested resource was not found.');

      case 500:
      case 502:
      case 503:
        return const Failure('Server error. Please try again later.');
    }

    if (serverMessage != null) {
      return Failure(serverMessage);
    }

    return const Failure('Something went wrong. Please try again.');
  }

  // Extract message from API response
  static String? _getServerMessage(dynamic data) {
    if (data is! Map) return null;

    final error = data['error'];

    if (error is Map && error['message'] != null) {
      return error['message'].toString();
    }

    if (data['message'] != null) {
      return data['message'].toString();
    }

    return null;
  }
}
