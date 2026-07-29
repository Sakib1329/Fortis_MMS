/// Manages build flavor configuration.
/// Works with native Android productFlavors and iOS schemes.
enum Flavor { development, staging, production }

class FlavorConfig {
  static Flavor? _flavor;

  static Flavor get current => _flavor ?? Flavor.development;

  static void init(Flavor flavor) => _flavor = flavor;

  static bool get isDevelopment => current == Flavor.development;
  static bool get isStaging => current == Flavor.staging;
  static bool get isProduction => current == Flavor.production;

  /// App suffix for non-production builds (e.g., ".dev", ".stg")
  static String get appIdSuffix => switch (current) {
        Flavor.development => '.dev',
        Flavor.staging => '.stg',
        Flavor.production => '',
      };

  /// Display name suffix
  static String get nameSuffix => switch (current) {
        Flavor.development => ' (Dev)',
        Flavor.staging => ' (Staging)',
        Flavor.production => '',
      };
}
