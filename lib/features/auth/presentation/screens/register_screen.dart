import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iti_cu/features/auth/presentation/screens/login_screen.dart';
import 'package:iti_cu/features/auth/presentation/widgets/register_form.dart';

import '../../../../core/common_widgets/app_rich_text.dart';
import '../../../../core/resource/app_icons.dart';
import '../../../../core/resource/app_text_styles.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                SvgPicture.asset(AppIcons.appLogo, width: 120),
                SizedBox(height: 20),
                RegisterForm(),
                SizedBox(height: 50),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  ),
                  child: AppRichText(
                    coloredText: 'Sign In',
                    coloredTextStyle: AppTextStyles.cyan14SemiBold,
                    normalText: 'Already have an account? ',
                    normalTextStyle: AppTextStyles.grey14Regular,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
