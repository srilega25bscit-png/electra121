/// Environment and backend configuration for the application.
enum AppEnvironment { dev, staging, prod }

class AppConfig {
  AppConfig._();

  static const AppEnvironment environment = AppEnvironment.dev;

  static String get apiBaseUrl {
    switch (environment) {
      case AppEnvironment.dev:
        return 'https://api-dev.electra121.example.com/v1';
      case AppEnvironment.staging:
        return 'https://api-staging.electra121.example.com/v1';
      case AppEnvironment.prod:
        return 'https://api.electra121.example.com/v1';
    }
  }

  static const Duration apiTimeout = Duration(seconds: 15);
  static const bool useRemoteBackend = false;
  static const bool enableFirebase = false;
}
