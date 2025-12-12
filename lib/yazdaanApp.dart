import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yazdaan/config/theme.dart';
import 'package:yazdaan/login/login_screen.dart';
import 'package:yazdaan/splashScreen.dart';
import 'package:yazdaan/theme/theme_controller.dart';

class YazdaanApp extends StatefulWidget {
  const YazdaanApp({Key? key}) : super(key: key);

  @override
  State<YazdaanApp> createState() => _YazdaanAppState();
}

class _YazdaanAppState extends State<YazdaanApp> {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetBuilder<ThemeController>(
          builder:
              (ctr) => GetMaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'DAL',
                theme: lightTheme,
                darkTheme: darkTheme,
                themeMode: ctr.theme,

                fallbackLocale: const Locale('en'),

                home: const SplashScreen(),
              ),
        );
      },
    );
  }
}
