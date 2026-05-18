import 'package:flutter/material.dart';
import 'package:iti_cu/core/common_widgets/app_button.dart';
import 'package:iti_cu/core/resource/app_text_styles.dart';
import 'package:iti_cu/core/services/firebase_auth_service.dart';
import 'package:iti_cu/core/utils/app_validator.dart';
import 'package:iti_cu/features/main/presentation/screens/main_screen.dart';

import '../../../../core/common_widgets/app_text_field.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool isLoading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          AppTextField(
            title: 'Email Address',
            controller: _emailController,
            validator: (value) => AppValidator.validateEmail(value),
          ),
          SizedBox(height: 8),
          AppTextField(
            validator: (value) => AppValidator.validatePassword(value),
            title: 'Password',
            controller: _passwordController,
            isPasswordField: true,
          ),
          SizedBox(height: 25),
          AppButton(
            label: isLoading ? 'Loading...' : 'Login',
            onPressed: () async {
              if (_formKey.currentState!.validate()) {
                setState(() {
                  isLoading = true;
                  errorMessage = null;
                });
                try {
                  await FirebaseAuthService.login(
                    _emailController.text,
                    _passwordController.text,
                  );
                  if (!context.mounted) return;
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MainScreen()),
                  );
                } catch (e) {
                  setState(() {
                    errorMessage = e.toString();
                  });
                } finally {
                  if (mounted) {
                    setState(() {
                      isLoading = false;
                    });
                  }
                }
              }
            },
          ),
          if (errorMessage != null)
            Text(errorMessage!, style: AppTextStyles.red14Regular),
        ],
      ),
    );
  }
}
