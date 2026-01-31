import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../analytics/analytics_service.dart';
import '../analytics/noop_analytics_service.dart';
import '../biometric/biometric_service.dart';
import '../logging/logger_service.dart';
import '../network/dio_client.dart';
import '../storage/shared_preferences_service.dart';
import '../storage/secure_storage_service.dart';
import '../storage/storage_service.dart';

/// Dependency Injection Container using Riverpod Providers
/// All app-level dependencies are defined here

// ============================================================================
// Core Services
// ============================================================================

/// Logger Service Provider
final loggerServiceProvider = Provider<LoggerService>((ref) {
  return LoggerService();
});

/// Analytics Service Provider
final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  return NoOpAnalyticsService();
});

/// Biometric Service Provider
final biometricServiceProvider = Provider<BiometricService>((ref) {
  return BiometricService();
});

// ============================================================================
// Storage Services
// ============================================================================

/// Regular Storage Service Provider (SharedPreferences)
/// Use this for non-sensitive data that needs to persist
final storageServiceProvider = Provider<StorageService>((ref) {
  return SharedPreferencesService();
});

/// Secure Storage Service Provider (FlutterSecureStorage)
/// Use this for sensitive data like tokens
final secureStorageServiceProvider = Provider<StorageService>((ref) {
  return SecureStorageService();
});

// ============================================================================
// Network Services
// ============================================================================

/// Dio Client Provider
final dioClientProvider = Provider<DioClient>((ref) {
  final storageService = ref.watch(secureStorageServiceProvider);
  return DioClient(storageService);
});

// ============================================================================
// Initialization Provider
// ============================================================================

/// Initialize all services that need initialization
/// Call this provider in main.dart before runApp
final initializeServicesProvider = FutureProvider<void>((ref) async {
  // Initialize Logger
  ref.read(loggerServiceProvider).init();

  // Initialize Analytics
  await ref.read(analyticsServiceProvider).init();

  // Initialize Storage Services
  await ref.read(storageServiceProvider).init();
  await ref.read(secureStorageServiceProvider).init();

  // Log initialization complete
  ref.read(loggerServiceProvider).info('All services initialized successfully');
});
