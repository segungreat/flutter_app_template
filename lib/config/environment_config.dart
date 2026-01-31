enum Environment { dev, staging, prod }

class EnvironmentConfig {
  static Environment _environment = Environment.dev;

  static void setEnvironment(Environment env) {
    _environment = env;
  }

  static Environment get environment => _environment;

  static String get baseUrl {
    switch (_environment) {
      case Environment.dev:
        return 'https://api-dev.example.com';
      case Environment.staging:
        return 'https://api-staging.example.com';
      case Environment.prod:
        return 'https://api.example.com';
    }
  }

  static String get appName {
    switch (_environment) {
      case Environment.dev:
        return 'App Dev';
      case Environment.staging:
        return 'App Staging';
      case Environment.prod:
        return 'App';
    }
  }

  static bool get enableLogging {
    return _environment != Environment.prod;
  }

  static bool get enableAnalytics {
    return _environment == Environment.prod;
  }

  // Add more environment-specific configurations as needed
  static Duration get apiTimeout => const Duration(seconds: 30);
  
  static int get maxRetryAttempts => 3;
}
