import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'app/app.dart';
import 'app/config/app_config.dart';
import 'app/config/flavor_config.dart';
import 'app/core/di/injection_container.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  await GetStorage.init();

  // ── DEV environment ──
  FlavorConfig.init(Flavor.development);
  AppConfig.init(environment: Environment.development);

  await InjectionContainer.initCritical();

  runApp(const MyApp());

  WidgetsBinding.instance.addPostFrameCallback((_) async {
    await InjectionContainer.initDeferred();
  });
}
