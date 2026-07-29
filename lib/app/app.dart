import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'core/services/auth_service.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'shared/theme/app_theme.dart';
import 'shared/widgets/network_status_widget.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Design canvas from Figma (iPhone 14 Pro baseline)
  static const Size _designSize = Size(393, 852);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: _designSize,
      minTextAdapt: true,
      splitScreenMode: true,
      ensureScreenSize: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'Fortis MMS',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.system,
          initialRoute: AuthService.to.isAuthenticated.value
              ? AppRoutes.home
              : AppRoutes.login,
          getPages: AppPages.routes,
          defaultTransition: Transition.cupertino,
          enableLog: false,
          builder: (context, child) {
            return NetworkStatusWidget(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () => FocusManager
                    .instance.primaryFocus
                    ?.unfocus(),
                child: child!,
              ),
            );
          },
        );
      },
    );
  }
}
