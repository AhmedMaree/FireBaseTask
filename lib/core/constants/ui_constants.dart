import 'package:flutter/material.dart';
import 'package:iti_cu/core/resource/app_icons.dart';
import 'package:iti_cu/features/account/presentation/scrrens/account_screen.dart';
import 'package:iti_cu/features/account/presentation/ui_models/account_item.dart';
import 'package:iti_cu/features/chat/presentation/screens/chat_screen.dart';
import 'package:iti_cu/features/home/presentation/screens/home_screen.dart';
import 'package:iti_cu/features/main/presentation/ui_models/nav_item.dart';
import 'package:iti_cu/features/profile/presentation/user_profile_screen.dart';

import '../../features/story/presentation/screens/user_story_screen.dart';

class UiConstants {
  UiConstants._();

  static final navItems = [
    NavItem('Home', AppIcons.home, HomeScreen()),
    NavItem('Chat', AppIcons.chat, ChatScreen()),
    NavItem('Account', AppIcons.profile, AccountScreen()),
  ];

  static final accountItems = [
    AccountItem('Profile', AppIcons.profile, UserProfileScreen()),
    AccountItem('Story', AppIcons.story, UserStoryScreen()),
    AccountItem('Notifications', AppIcons.notifications, Container()),
    AccountItem('Logout', AppIcons.logout, Container()),
  ];
}
