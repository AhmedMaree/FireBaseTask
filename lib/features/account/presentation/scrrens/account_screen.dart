import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iti_cu/core/constants/ui_constants.dart';
import 'package:iti_cu/core/resource/app_text_styles.dart';

import '../../../../core/services/firebase_auth_service.dart';
import '../../../auth/presentation/screens/login_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: ListView.separated(
            itemBuilder: (context, index) => ListTile(
              leading: SvgPicture.asset(UiConstants.accountItems[index].icon),
              title: Text(
                UiConstants.accountItems[index].title,
                style: AppTextStyles.grey14Regular,
              ),
              onTap: () =>
                  UiConstants.accountItems.lastIndexOf(
                        UiConstants.accountItems.last,
                      ) !=
                      index
                  ? Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            UiConstants.accountItems[index].route,
                      ),
                    )
                  : _showLogoutDialog(context),
            ),
            separatorBuilder: (context, index) => SizedBox(height: 8),
            itemCount: UiConstants.accountItems.length,
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Sign out'),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              FirebaseAuthService.logout();
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
                (route) => false,
              );
            },
            child: Text('Logout'),
          ),
        ],
      ),
    );
  }
}
