import 'package:logger/logger.dart';
import '../../config/environment_config.dart';

/// Logger service for application-wide logging
class LoggerService {
  static final LoggerService _instance = LoggerService._internal();
  factory LoggerService() => _instance;
  LoggerService._internal();

  late final Logger _logger;

  void init() {
    _logger = Logger(
      filter: ProductionFilter(),
      printer: PrettyPrinter(
        methodCount: 2,
        errorMethodCount: 8,
        lineLength: 120,
        colors: true,
        printEmojis: true,
        printTime: true,
      ),
      level: EnvironmentConfig.enableLogging ? Level.debug : Level.off,
    );
  }

  /// Log a trace message
  void trace(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (EnvironmentConfig.enableLogging) {
      _logger.t(message, error: error, stackTrace: stackTrace);
    }
  }

  /// Log a debug message
  void debug(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (EnvironmentConfig.enableLogging) {
      _logger.d(message, error: error, stackTrace: stackTrace);
    }
  }

  /// Log an info message
  void info(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (EnvironmentConfig.enableLogging) {
      _logger.i(message, error: error, stackTrace: stackTrace);
    }
  }

  /// Log a warning message
  void warning(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (EnvironmentConfig.enableLogging) {
      _logger.w(message, error: error, stackTrace: stackTrace);
    }
  }

  /// Log an error message
  void error(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (EnvironmentConfig.enableLogging) {
      _logger.e(message, error: error, stackTrace: stackTrace);
    }
  }

  /// Log a fatal message
  void fatal(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (EnvironmentConfig.enableLogging) {
      _logger.f(message, error: error, stackTrace: stackTrace);
    }
  }
}

/// Custom filter to enable logging in debug mode
class ProductionFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    return EnvironmentConfig.enableLogging;
  }
}
