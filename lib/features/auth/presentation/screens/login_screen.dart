import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iti_cu/core/common_widgets/app_rich_text.dart';
import 'package:iti_cu/core/resource/app_icons.dart';
import 'package:iti_cu/core/resource/app_text_styles.dart';
import 'package:iti_cu/features/auth/presentation/screens/register_screen.dart';
import 'package:iti_cu/features/auth/presentation/widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                LoginForm(),
                SizedBox(height: 50),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RegisterScreen()),
                  ),
                  child: AppRichText(
                    coloredText: 'Sign Up',
                    coloredTextStyle: AppTextStyles.cyan14SemiBold,
                    normalText: 'Don\'t have an account? ',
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
