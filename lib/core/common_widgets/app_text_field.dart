import 'package:flutter/material.dart';
import 'package:iti_cu/core/utils/app_validator.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.title,
    required this.controller,
    this.isPasswordField = false,
    this.validator,
    this.lines = 1,
  });

  final String title;
  final TextEditingController controller;
  final bool isPasswordField;
  final String? Function(String?)? validator;
  final int lines;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(title),
        TextFormField(
          maxLines: lines,
          validator: validator ?? (value) => AppValidator.isBlank(value!),
          controller: controller,
          obscureText: isPasswordField,
          decoration: InputDecoration(
            suffixIcon: isPasswordField ? Icon(Icons.visibility) : null,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }
}
