import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle grey20Bold = TextStyle(
    color: AppColors.grey,
    fontSize: 20,
    fontWeight: .bold,
  );
  static const TextStyle grey14Regular = TextStyle(
    color: AppColors.grey,
    fontSize: 14,
    fontWeight: .normal,
  );

  static const TextStyle red14Regular = TextStyle(
    color: AppColors.red,
    fontSize: 14,
    fontWeight: .normal,
  );
  static const TextStyle cyan14SemiBold = TextStyle(
    color: AppColors.cyan,
    fontSize: 14,
    fontWeight: .w600,
  );

  static const TextStyle white18Bold = TextStyle(
    color: AppColors.white,
    fontSize: 18,
    fontWeight: .bold,
  );
}
