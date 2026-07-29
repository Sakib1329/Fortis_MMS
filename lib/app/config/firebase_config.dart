import 'app_config.dart';

/// Firebase configuration placeholder per environment.
class FirebaseConfig {
  FirebaseConfig._();

  static bool get isEnabled =>
      AppConfig.instance.environment != Environment.development;

  static String? get projectId => null;
}
