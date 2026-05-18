import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:iti_cu/core/common_model/app_user.dart';
import 'package:iti_cu/core/common_widgets/app_button.dart';
import 'package:iti_cu/core/common_widgets/app_text_field.dart';
import 'package:iti_cu/core/resource/app_text_styles.dart';
import 'package:iti_cu/core/services/firebase_auth_service.dart';
import 'package:iti_cu/core/services/firebase_firestore_service.dart';
import 'package:iti_cu/core/services/firebase_user_status.dart';
import 'package:iti_cu/features/home/presentation/widgets/user_status_widget.dart';

class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final GlobalKey<FormState> _fKey = GlobalKey();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  bool _isLoading = true;
  String? _message;

  @override
  void initState() {
    getUser();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _fKey,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          _ProfileHeader(nameController: _nameController),
          SizedBox(height: 24),
          AppTextField(title: 'Name', controller: _nameController),
          SizedBox(height: 8),
          AppTextField(title: 'phone', controller: _phoneController),
          SizedBox(height: 8),
          AppTextField(title: 'Address', controller: _addressController),
          SizedBox(height: 25),
          AppButton(
            label: _isLoading ? 'Loading...' : 'Update Profile',
            onPressed: () async {
              if (!_isLoading && _fKey.currentState!.validate()) {
                await FirebaseFirestoreService.saveUserData(
                  AppUser(
                    _nameController.text,
                    _phoneController.text,
                    _addressController.text,
                    FirebaseAuthService.getCurrentUser()!.email!,
                    FirebaseAuthService.getCurrentUser()!.uid,
                  ),
                );
                if (!mounted) return;
                setState(() {
                  _message = 'Profile updated';
                });
              }
            },
          ),
          if (_message != null) ...[
            SizedBox(height: 8),
            Text(_message!, style: AppTextStyles.cyan14SemiBold),
          ],
        ],
      ),
    );
  }

  Future<void> getUser() async {
    final currentUser = FirebaseAuthService.getCurrentUser()!;
    await FirebaseFirestoreService.ensureUserData(
      uid: currentUser.uid,
      email: currentUser.email!,
      name: currentUser.displayName,
    );
    AppUser appUser = await FirebaseFirestoreService.getUserData(
      currentUser.uid,
    );
    if (!mounted) return;
    _nameController.text = appUser.name;
    _addressController.text = appUser.address;
    _phoneController.text = appUser.phone;
    setState(() {
      _isLoading = false;
    });
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.nameController});

  final TextEditingController nameController;

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuthService.getCurrentUser()!.uid;

    return Row(
      children: [
        CircleAvatar(
          radius: 28,
          child: AnimatedBuilder(
            animation: nameController,
            builder: (context, _) {
              final name = nameController.text.trim();
              return Text(
                name.isEmpty ? '?' : name[0].toUpperCase(),
                style: AppTextStyles.grey20Bold,
              );
            },
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              AnimatedBuilder(
                animation: nameController,
                builder: (context, _) => Text(
                  nameController.text.trim().isEmpty
                      ? 'Your account'
                      : nameController.text.trim(),
                  style: AppTextStyles.grey20Bold,
                ),
              ),
              SizedBox(height: 6),
              StreamBuilder<DatabaseEvent>(
                stream: FirebaseUserStatus.getStatus(userId),
                builder: (context, snapshot) {
                  final data = snapshot.data?.snapshot.value;
                  if (data == null) {
                    return UserStatusWidget(isOnline: false);
                  }
                  final map = Map<String, dynamic>.from(data as Map);
                  return UserStatusWidget(isOnline: map['online'] == true);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
