import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:iti_cu/core/resource/app_text_styles.dart';
import 'package:iti_cu/core/services/firebase_auth_service.dart';
import 'package:iti_cu/core/services/firebase_firestore_service.dart';
import 'package:iti_cu/core/services/firebase_user_status.dart';
import 'package:iti_cu/core/services/user_manager.dart';
import 'package:iti_cu/features/home/presentation/widgets/user_status_widget.dart';

class HomeAppBar extends StatefulWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  State<HomeAppBar> createState() => _HomeAppBarState();

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class _HomeAppBarState extends State<HomeAppBar> {
  final UserManager manager = UserManager();
  final userId = FirebaseAuthService.getCurrentUser()!.uid;
  String userName = 'username';
  @override
  void initState() {
    manager.init(userId);
    _loadUserName();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Column(
        crossAxisAlignment: .start,
        mainAxisSize: .min,
        children: [
          Text(userName, style: AppTextStyles.grey20Bold),
          SizedBox(height: 4),
          StreamBuilder<DatabaseEvent>(
            stream: FirebaseUserStatus.getStatus(userId),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return SizedBox();
              final data = snapshot.data?.snapshot.value;
              if (data == null) return UserStatusWidget(isOnline: false);
              final map = Map<String, dynamic>.from(data as Map);
              if (map['online'] == true) {
                debugPrint("is Online ${map['online']}");
                return UserStatusWidget(isOnline: true);
              }
              if (map['typing'] == true) {
                return Text('Typing...', style: AppTextStyles.grey14Regular);
              }
              return Text(
                'last seen ${map['last_seen']}',
                style: AppTextStyles.grey14Regular,
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _loadUserName() async {
    final currentUser = FirebaseAuthService.getCurrentUser()!;
    await FirebaseFirestoreService.ensureUserData(
      uid: currentUser.uid,
      email: currentUser.email!,
      name: currentUser.displayName,
    );
    final appUser = await FirebaseFirestoreService.getUserData(userId);
    if (!mounted) return;
    setState(() {
      userName = appUser.name;
    });
  }
}
