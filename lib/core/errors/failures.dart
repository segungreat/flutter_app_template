import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;
  final dynamic data;

  const Failure({
    required this.message,
    this.statusCode,
    this.data,
  });

  @override
  List<Object?> get props => [message, statusCode, data];
}

// Server Failure
class ServerFailure extends Failure {
  const ServerFailure({
    required super.message,
    super.statusCode,
    super.data,
  });
}

// Cache Failure
class CacheFailure extends Failure {
  const CacheFailure({
    required super.message,
    super.statusCode,
    super.data,
  });
}

// Network Failure
class NetworkFailure extends Failure {
  const NetworkFailure({
    required super.message,
    super.statusCode,
    super.data,
  });
}

// Validation Failure
class ValidationFailure extends Failure {
  const ValidationFailure({
    required super.message,
    super.statusCode,
    super.data,
  });
}

// Authentication Failure
class AuthenticationFailure extends Failure {
  const AuthenticationFailure({
    required super.message,
    super.statusCode,
    super.data,
  });
}

// Authorization Failure
class AuthorizationFailure extends Failure {
  const AuthorizationFailure({
    required super.message,
    super.statusCode,
    super.data,
  });
}

// Not Found Failure
class NotFoundFailure extends Failure {
  const NotFoundFailure({
    required super.message,
    super.statusCode,
    super.data,
  });
}

// Timeout Failure
class TimeoutFailure extends Failure {
  const TimeoutFailure({
    required super.message,
    super.statusCode,
    super.data,
  });
}

// Unknown Failure
class UnknownFailure extends Failure {
  const UnknownFailure({
    required super.message,
    super.statusCode,
    super.data,
  });
}

// Biometric Failure
class BiometricFailure extends Failure {
  const BiometricFailure({
    required super.message,
    super.statusCode,
    super.data,
  });
}
