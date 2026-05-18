import 'package:flutter/material.dart';
import 'package:iti_cu/core/resource/app_colors.dart';
import 'package:iti_cu/core/resource/app_text_styles.dart';

import '../features/splash/splash_screen.dart';

final GlobalKey<NavigatorState> navigationKey = GlobalKey();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigationKey,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: AppColors.primary,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.primary,
          titleTextStyle: AppTextStyles.grey20Bold,
        ),
      ),
      home: SplashScreen(),
    );
  }
}
