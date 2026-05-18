import 'package:flutter/material.dart';
import 'package:iti_cu/core/resource/app_colors.dart';
import 'package:iti_cu/core/resource/app_text_styles.dart';

class AppButton extends StatelessWidget {
  const AppButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.grey,
        foregroundColor: AppColors.white,
        textStyle: AppTextStyles.white18Bold,
        minimumSize: Size.fromHeight(50),
        padding: EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(label, style: AppTextStyles.white18Bold),
    );
  }
}
