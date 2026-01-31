class AppConstants {
  // App Info
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';

  // Storage Keys
  static const String themeKey = 'theme_mode';
  static const String languageKey = 'language';
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user_data';
  static const String isFirstLaunchKey = 'is_first_launch';
  static const String biometricEnabledKey = 'biometric_enabled';
  static const String lastAuthTimeKey = 'last_auth_time';

  // API Constants
  static const String apiVersion = 'v1';
  static const String contentType = 'application/json';
  static const String accept = 'application/json';

  // Time Constants
  static const int splashDuration = 2; // seconds
  static const int reAuthTimeoutSeconds = 10; // Re-auth after 10 seconds of inactivity
  static const int tokenRefreshBuffer = 300; // 5 minutes before expiry

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 50;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;

  // Animation
  static const int defaultAnimationDuration = 300; // milliseconds
  static const int fastAnimationDuration = 150;
  static const int slowAnimationDuration = 500;

  // Routes (defined in app_router.dart)
  static const String splashRoute = '/';
  static const String loginRoute = '/login';
  static const String registerRoute = '/register';
  static const String forgotPasswordRoute = '/forgot-password';
  static const String homeRoute = '/home';
  static const String profileRoute = '/profile';
  static const String settingsRoute = '/settings';
}
