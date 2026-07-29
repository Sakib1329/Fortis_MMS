enum Environment { development, staging, production }

class AppConfig {
  static late AppConfig _instance;
  static AppConfig get instance => _instance;

  final Environment environment;
  final String baseUrl;
  final String appName;
  final bool enableLogging;
  final bool enableCrashlytics;
  final int connectTimeout = 30000; // ms
  final int receiveTimeout = 30000; // ms

  AppConfig._({
    required this.environment,
    required this.baseUrl,
    required this.appName,
    required this.enableLogging,
    required this.enableCrashlytics,
  });

  static void init({required Environment environment}) {
    switch (environment) {
      case Environment.development:
        _instance = AppConfig._(
          environment: environment,
          baseUrl: 'https://mms.fortisautomation.com/api/',
          appName: 'Fortis MMS (Dev)',
          enableLogging: true,
          enableCrashlytics: false,
        );
      case Environment.staging:
        _instance = AppConfig._(
          environment: environment,
          baseUrl: 'https://mms.fortisautomation.com/api/',
          appName: 'Fortis MMS (Staging)',
          enableLogging: true,
          enableCrashlytics: true,
        );
      case Environment.production:
        _instance = AppConfig._(
          environment: environment,
          baseUrl: 'https://mms.fortisautomation.com/api/',
          appName: 'Fortis MMS',
          enableLogging: false,
          enableCrashlytics: true,
        );
    }
  }

  bool get isDevelopment => environment == Environment.development;
  bool get isProduction => environment == Environment.production;
}
