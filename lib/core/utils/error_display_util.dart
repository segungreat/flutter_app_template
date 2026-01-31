import 'package:flutter/material.dart';
import '../errors/failures.dart';
import '../theme/app_colors.dart';
import 'error_handler.dart';

enum ErrorDisplayType { snackbar, dialog, both }

class ErrorDisplayUtil {
  /// Show error using the specified display type
  static void showError(
    BuildContext context,
    Failure failure, {
    ErrorDisplayType displayType = ErrorDisplayType.snackbar,
    VoidCallback? onRetry,
  }) {
    final message = ErrorHandler.getErrorMessage(failure);

    switch (displayType) {
      case ErrorDisplayType.snackbar:
        _showSnackBar(context, message, failure);
        break;
      case ErrorDisplayType.dialog:
        _showDialog(context, message, failure, onRetry);
        break;
      case ErrorDisplayType.both:
        _showSnackBar(context, message, failure);
        _showDialog(context, message, failure, onRetry);
        break;
    }
  }

  /// Show error as a SnackBar
  static void _showSnackBar(
    BuildContext context,
    String message,
    Failure failure,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              _getIconForFailure(failure),
              color: AppColors.white,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: _getColorForFailure(failure, isDark),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: 'Dismiss',
          textColor: AppColors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  /// Show error as a Dialog
  static void _showDialog(
    BuildContext context,
    String message,
    Failure failure,
    VoidCallback? onRetry,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            Icon(
              _getIconForFailure(failure),
              color: _getColorForFailure(failure, false),
            ),
            const SizedBox(width: 12),
            Text(_getTitleForFailure(failure)),
          ],
        ),
        content: Text(message),
        actions: [
          if (onRetry != null)
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                onRetry();
              },
              child: const Text('Retry'),
            ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  /// Show success message
  static void showSuccess(
    BuildContext context,
    String message, {
    ErrorDisplayType displayType = ErrorDisplayType.snackbar,
  }) {
    if (displayType == ErrorDisplayType.snackbar ||
        displayType == ErrorDisplayType.both) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(
                Icons.check_circle,
                color: AppColors.white,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: const Duration(seconds: 3),
        ),
      );
    }

    if (displayType == ErrorDisplayType.dialog ||
        displayType == ErrorDisplayType.both) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: AppColors.success),
              SizedBox(width: 12),
              Text('Success'),
            ],
          ),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  /// Get icon based on failure type
  static IconData _getIconForFailure(Failure failure) {
    if (failure is NetworkFailure || failure is TimeoutFailure) {
      return Icons.wifi_off;
    } else if (failure is AuthenticationFailure ||
        failure is AuthorizationFailure) {
      return Icons.lock;
    } else if (failure is ValidationFailure) {
      return Icons.error_outline;
    } else if (failure is NotFoundFailure) {
      return Icons.search_off;
    } else {
      return Icons.error;
    }
  }

  /// Get color based on failure type
  static Color _getColorForFailure(Failure failure, bool isDark) {
    if (failure is NetworkFailure || failure is TimeoutFailure) {
      return AppColors.warning;
    } else if (failure is ValidationFailure) {
      return AppColors.info;
    } else {
      return AppColors.error;
    }
  }

  /// Get title based on failure type
  static String _getTitleForFailure(Failure failure) {
    if (failure is NetworkFailure) {
      return 'Network Error';
    } else if (failure is TimeoutFailure) {
      return 'Timeout';
    } else if (failure is AuthenticationFailure) {
      return 'Authentication Error';
    } else if (failure is AuthorizationFailure) {
      return 'Access Denied';
    } else if (failure is ValidationFailure) {
      return 'Validation Error';
    } else if (failure is NotFoundFailure) {
      return 'Not Found';
    } else if (failure is ServerFailure) {
      return 'Server Error';
    } else {
      return 'Error';
    }
  }
}
