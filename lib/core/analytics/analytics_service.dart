/// Abstract analytics service interface
/// This allows for easy swapping between different analytics providers
/// (Firebase Analytics, Mixpanel, Amplitude, etc.)
abstract class AnalyticsService {
  /// Initialize analytics
  Future<void> init();

  /// Log an event
  Future<void> logEvent({
    required String name,
    Map<String, dynamic>? parameters,
  });

  /// Set user properties
  Future<void> setUserProperty({
    required String name,
    required String value,
  });

  /// Set user ID
  Future<void> setUserId(String? userId);

  /// Log screen view
  Future<void> logScreenView({
    required String screenName,
    String? screenClass,
  });

  /// Log login event
  Future<void> logLogin({String? method});

  /// Log signup event
  Future<void> logSignup({String? method});

  /// Log purchase event
  Future<void> logPurchase({
    required double value,
    required String currency,
    Map<String, dynamic>? parameters,
  });

  /// Reset analytics data
  Future<void> resetAnalyticsData();
}
