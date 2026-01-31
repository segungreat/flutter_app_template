import '../../config/environment_config.dart';
import '../logging/logger_service.dart';
import 'analytics_service.dart';

/// No-operation analytics implementation
/// This implementation does nothing but log analytics calls
/// Use this when you don't have an analytics provider set up yet
/// or when you want to disable analytics
class NoOpAnalyticsService implements AnalyticsService {
  final LoggerService _logger = LoggerService();

  @override
  Future<void> init() async {
    if (EnvironmentConfig.enableAnalytics) {
      _logger.info('Analytics initialized (No-Op)');
    }
  }

  @override
  Future<void> logEvent({
    required String name,
    Map<String, dynamic>? parameters,
  }) async {
    if (EnvironmentConfig.enableAnalytics) {
      _logger.debug('Analytics Event: $name, Parameters: $parameters');
    }
  }

  @override
  Future<void> setUserProperty({
    required String name,
    required String value,
  }) async {
    if (EnvironmentConfig.enableAnalytics) {
      _logger.debug('Analytics User Property: $name = $value');
    }
  }

  @override
  Future<void> setUserId(String? userId) async {
    if (EnvironmentConfig.enableAnalytics) {
      _logger.debug('Analytics User ID: $userId');
    }
  }

  @override
  Future<void> logScreenView({
    required String screenName,
    String? screenClass,
  }) async {
    if (EnvironmentConfig.enableAnalytics) {
      _logger.debug('Analytics Screen View: $screenName ($screenClass)');
    }
  }

  @override
  Future<void> logLogin({String? method}) async {
    if (EnvironmentConfig.enableAnalytics) {
      _logger.debug('Analytics Login: $method');
    }
  }

  @override
  Future<void> logSignup({String? method}) async {
    if (EnvironmentConfig.enableAnalytics) {
      _logger.debug('Analytics Signup: $method');
    }
  }

  @override
  Future<void> logPurchase({
    required double value,
    required String currency,
    Map<String, dynamic>? parameters,
  }) async {
    if (EnvironmentConfig.enableAnalytics) {
      _logger.debug(
        'Analytics Purchase: $value $currency, Parameters: $parameters',
      );
    }
  }

  @override
  Future<void> resetAnalyticsData() async {
    if (EnvironmentConfig.enableAnalytics) {
      _logger.debug('Analytics Data Reset');
    }
  }
}
