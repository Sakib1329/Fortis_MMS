class FeatureFlags {
  FeatureFlags._();

  static const bool enableAnalytics =
      bool.fromEnvironment('ENABLE_ANALYTICS', defaultValue: true);

  static const bool enableCrashlytics =
      bool.fromEnvironment('ENABLE_CRASHLYTICS', defaultValue: true);

  static const bool useMockApi =
      bool.fromEnvironment('MOCK_API', defaultValue: false);

  static const bool enableBiometrics =
      bool.fromEnvironment('ENABLE_BIOMETRICS', defaultValue: true);
}
