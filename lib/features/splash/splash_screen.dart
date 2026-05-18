import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iti_cu/core/resource/app_icons.dart';
import 'package:iti_cu/core/resource/app_text_styles.dart';
import 'package:iti_cu/core/services/firebase_auth_service.dart';
import 'package:iti_cu/features/auth/presentation/screens/login_screen.dart';
import 'package:iti_cu/features/main/presentation/screens/main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    _init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            SvgPicture.asset(AppIcons.appLogo, width: 100),
            SizedBox(height: 15),
            Text('Chat App', style: AppTextStyles.grey20Bold),
          ],
        ),
      ),
    );
  }

  void _init() {
    Timer(Duration(seconds: 3), () {
      if (FirebaseAuthService.getCurrentUser() == null) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MainScreen()),
        );
      }
    });
  }
}
