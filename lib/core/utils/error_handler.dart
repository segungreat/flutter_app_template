import 'package:dio/dio.dart';
import '../errors/exceptions.dart';
import '../errors/failures.dart';

class ErrorHandler {
  static Failure handleException(dynamic error) {
    if (error is DioException) {
      return _handleDioError(error);
    } else if (error is ServerException) {
      return ServerFailure(
        message: error.message,
        statusCode: error.statusCode,
        data: error.data,
      );
    } else if (error is CacheException) {
      return CacheFailure(message: error.message);
    } else if (error is NetworkException) {
      return NetworkFailure(message: error.message);
    } else if (error is ValidationException) {
      return ValidationFailure(
        message: error.message,
        data: error.errors,
      );
    } else if (error is UnauthorizedException) {
      return AuthenticationFailure(message: error.message);
    } else if (error is BiometricException) {
      return BiometricFailure(
        message: error.message,
        data: error.code,
      );
    } else {
      return UnknownFailure(message: error.toString());
    }
  }

  static Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutFailure(
          message: 'Request timeout. Please check your connection and try again.',
          statusCode: error.response?.statusCode,
        );

      case DioExceptionType.badResponse:
        return _handleStatusCode(error.response!);

      case DioExceptionType.cancel:
        return const UnknownFailure(message: 'Request was cancelled');

      case DioExceptionType.connectionError:
        return NetworkFailure(
          message: 'No internet connection. Please check your network.',
          statusCode: error.response?.statusCode,
        );

      case DioExceptionType.badCertificate:
        return const NetworkFailure(
          message: 'Certificate verification failed',
        );

      case DioExceptionType.unknown:
      default:
        if (error.message?.contains('SocketException') ?? false) {
          return const NetworkFailure(
            message: 'No internet connection',
          );
        }
        return UnknownFailure(
          message: error.message ?? 'An unexpected error occurred',
        );
    }
  }

  static Failure _handleStatusCode(Response response) {
    final statusCode = response.statusCode ?? 0;
    final message = _extractErrorMessage(response);

    switch (statusCode) {
      case 400:
        return ValidationFailure(
          message: message ?? 'Invalid request',
          statusCode: statusCode,
          data: response.data,
        );

      case 401:
        return AuthenticationFailure(
          message: message ?? 'Authentication failed',
          statusCode: statusCode,
        );

      case 403:
        return AuthorizationFailure(
          message: message ?? 'Access denied',
          statusCode: statusCode,
        );

      case 404:
        return NotFoundFailure(
          message: message ?? 'Resource not found',
          statusCode: statusCode,
        );

      case 408:
        return TimeoutFailure(
          message: message ?? 'Request timeout',
          statusCode: statusCode,
        );

      case 422:
        return ValidationFailure(
          message: message ?? 'Validation failed',
          statusCode: statusCode,
          data: response.data,
        );

      case 500:
      case 501:
      case 502:
      case 503:
        return ServerFailure(
          message: message ?? 'Server error. Please try again later.',
          statusCode: statusCode,
        );

      default:
        return ServerFailure(
          message: message ?? 'An error occurred',
          statusCode: statusCode,
          data: response.data,
        );
    }
  }

  static String? _extractErrorMessage(Response response) {
    try {
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return data['message'] as String? ??
            data['error'] as String? ??
            data['msg'] as String?;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static String getErrorMessage(Failure failure) {
    return failure.message;
  }
}
