import 'package:flutter/material.dart';
import 'package:iti_cu/core/resource/app_text_styles.dart';

import '../../../../core/resource/app_colors.dart';

class UserStatusWidget extends StatelessWidget {
  const UserStatusWidget({super.key, required this.isOnline});

  final bool isOnline;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 4,
          backgroundColor: isOnline ? AppColors.green : AppColors.grey,
        ),
        SizedBox(width: 8),
        Text(
          isOnline ? 'Online' : 'Offline',
          style: AppTextStyles.grey14Regular,
        ),
      ],
    );
  }
}
