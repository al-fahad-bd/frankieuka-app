import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/parent_screen/bindings/parent_screen_binding.dart';
import 'package:frankieuka/app/modules/profile_setup/bindings/profile_setup_binding.dart';
import 'package:frankieuka/app/modules/splash/bindings/splash_binding.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';
import 'core/theme/app_theme.dart';
import 'core/services/theme_service.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (_, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Social AI Wizard",
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeService().theme,

          // Routes

           initialBinding: SplashBinding(),
          initialRoute: Routes.SPLASH,

          getPages: AppPages.routes,
        );
      },
    );
  }
}
