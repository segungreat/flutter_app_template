import 'package:local_auth/local_auth.dart';
import 'package:local_auth/error_codes.dart' as auth_error;
import '../errors/exceptions.dart';
import '../logging/logger_service.dart';

/// Service for handling biometric authentication
class BiometricService {
  final LocalAuthentication _localAuth = LocalAuthentication();
  final LoggerService _logger = LoggerService();

  /// Check if the device supports biometric authentication
  Future<bool> isDeviceSupported() async {
    try {
      return await _localAuth.isDeviceSupported();
    } catch (e) {
      _logger.error('Error checking device support: $e');
      return false;
    }
  }

  /// Check if biometric authentication is available
  /// This checks if the device has biometric hardware AND the user has enrolled biometrics
  Future<bool> isBiometricAvailable() async {
    try {
      final isSupported = await _localAuth.isDeviceSupported();
      if (!isSupported) return false;

      return await _localAuth.canCheckBiometrics;
    } catch (e) {
      _logger.error('Error checking biometric availability: $e');
      return false;
    }
  }

  /// Get list of available biometric types
  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _localAuth.getAvailableBiometrics();
    } catch (e) {
      _logger.error('Error getting available biometrics: $e');
      return [];
    }
  }

  /// Authenticate using biometrics
  /// 
  /// [localizedReason] - The message to show to the user
  /// [useErrorDialogs] - Whether to show error dialogs
  /// [stickyAuth] - Whether to keep the authentication dialog on screen
  /// [biometricOnly] - Whether to only allow biometric authentication (no PIN/password fallback)
  Future<bool> authenticate({
    required String localizedReason,
    bool useErrorDialogs = true,
    bool stickyAuth = false,
    bool biometricOnly = false,
  }) async {
    try {
      // Check if biometrics are available
      final isAvailable = await isBiometricAvailable();
      if (!isAvailable) {
        throw BiometricException(
          message: 'Biometric authentication is not available on this device',
          code: 'NOT_AVAILABLE',
        );
      }

      // Authenticate
      final authenticated = await _localAuth.authenticate(
        localizedReason: localizedReason,
        options: AuthenticationOptions(
          useErrorDialogs: useErrorDialogs,
          stickyAuth: stickyAuth,
          biometricOnly: biometricOnly,
        ),
      );

      _logger.info('Biometric authentication result: $authenticated');
      return authenticated;
    } on BiometricException {
      rethrow;
    } catch (e) {
      _logger.error('Biometric authentication error: $e');
      
      // Handle specific error codes
      final errorCode = _getErrorCode(e);
      
      switch (errorCode) {
        case auth_error.notEnrolled:
          throw BiometricException(
            message: 'No biometrics enrolled. Please enroll in device settings.',
            code: errorCode,
          );
        case auth_error.notAvailable:
          throw BiometricException(
            message: 'Biometric authentication is not available',
            code: errorCode,
          );
        case auth_error.passcodeNotSet:
          throw BiometricException(
            message: 'Please set up a passcode in device settings',
            code: errorCode,
          );
        case auth_error.lockedOut:
        case auth_error.permanentlyLockedOut:
          throw BiometricException(
            message: 'Too many failed attempts. Please try again later.',
            code: errorCode,
          );
        default:
          throw BiometricException(
            message: 'Biometric authentication failed',
            code: errorCode,
          );
      }
    }
  }

  /// Stop authentication
  Future<void> stopAuthentication() async {
    try {
      await _localAuth.stopAuthentication();
    } catch (e) {
      _logger.error('Error stopping authentication: $e');
    }
  }

  /// Get human-readable name for biometric type
  String getBiometricTypeName(BiometricType type) {
    switch (type) {
      case BiometricType.face:
        return 'Face ID';
      case BiometricType.fingerprint:
        return 'Fingerprint';
      case BiometricType.iris:
        return 'Iris';
      case BiometricType.strong:
        return 'Strong Biometric';
      case BiometricType.weak:
        return 'Weak Biometric';
    }
  }

  /// Extract error code from exception
  String _getErrorCode(dynamic error) {
    final errorString = error.toString();
    
    if (errorString.contains('NotEnrolled')) {
      return auth_error.notEnrolled;
    } else if (errorString.contains('NotAvailable')) {
      return auth_error.notAvailable;
    } else if (errorString.contains('PasscodeNotSet')) {
      return auth_error.passcodeNotSet;
    } else if (errorString.contains('LockedOut')) {
      if (errorString.contains('Permanently')) {
        return auth_error.permanentlyLockedOut;
      }
      return auth_error.lockedOut;
    } else if (errorString.contains('UserCanceled')) {
      return 'UserCanceled';
    } else if (errorString.contains('Timeout')) {
      return 'Timeout';
    }
    
    return 'Unknown';
  }
}
