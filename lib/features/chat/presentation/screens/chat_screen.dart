import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:iti_cu/core/common_model/app_user.dart';
import 'package:iti_cu/core/resource/app_colors.dart';
import 'package:iti_cu/core/resource/app_text_styles.dart';
import 'package:iti_cu/core/services/firebase_auth_service.dart';
import 'package:iti_cu/core/services/firebase_firestore_service.dart';
import 'package:iti_cu/core/utils/app_validator.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final GlobalKey<FormState> _emailFormKey = GlobalKey<FormState>();
  String? _selectedEmail;

  @override
  void dispose() {
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuthService.getCurrentUser()!;
    final currentEmail = currentUser.email!.toLowerCase();

    return Scaffold(
      appBar: AppBar(
        title: Text(_selectedEmail == null ? 'Chats' : _selectedEmail!),
      ),
      body: Column(
        children: [
          if (_selectedEmail == null)
            Expanded(child: _buildStartChatView(currentUser.uid, currentEmail))
          else
            Expanded(
              child: _buildConversation(
                currentEmail: currentEmail,
                otherEmail: _selectedEmail!,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStartChatView(String currentUserId, String currentEmail) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Form(
            key: _emailFormKey,
            child: Row(
              crossAxisAlignment: .start,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      final error = AppValidator.validateEmail(value);
                      if (error != null) return error;
                      if (value!.trim().toLowerCase() == currentEmail) {
                        return 'Enter another email';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Chat with email',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                SizedBox(
                  height: 56,
                  child: FilledButton(
                    onPressed: () {
                      if (_emailFormKey.currentState!.validate()) {
                        setState(() {
                          _selectedEmail = _emailController.text
                              .trim()
                              .toLowerCase();
                        });
                      }
                    },
                    child: Icon(Icons.send),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Text('Registered users', style: AppTextStyles.grey20Bold),
          SizedBox(height: 8),
          Expanded(
            child: StreamBuilder<List<AppUser>>(
              stream: FirebaseFirestoreService.getUsersExcept(currentUserId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }
                final users = snapshot.data ?? [];
                if (users.isEmpty) {
                  return Center(
                    child: Text(
                      'No other registered users yet',
                      style: AppTextStyles.grey14Regular,
                    ),
                  );
                }

                return ListView.separated(
                  itemCount: users.length,
                  separatorBuilder: (context, index) => Divider(height: 1),
                  itemBuilder: (context, index) {
                    final user = users[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        child: Text(
                          user.name.isEmpty ? '?' : user.name[0].toUpperCase(),
                        ),
                      ),
                      title: Text(
                        user.name.isEmpty ? user.email : user.name,
                        style: AppTextStyles.grey14Regular,
                      ),
                      subtitle: Text(user.email),
                      trailing: Icon(Icons.chevron_right),
                      onTap: () {
                        setState(() {
                          _selectedEmail = user.email.toLowerCase();
                          _emailController.text = user.email;
                        });
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConversation({
    required String currentEmail,
    required String otherEmail,
  }) {
    return Column(
      children: [
        Expanded(
          child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: FirebaseFirestoreService.getMessages(
              currentEmail: currentEmail,
              otherEmail: otherEmail,
            ),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }

              final messages = snapshot.data?.docs ?? [];
              if (messages.isEmpty) {
                return Center(
                  child: Text(
                    'Start the conversation',
                    style: AppTextStyles.grey14Regular,
                  ),
                );
              }

              return ListView.builder(
                reverse: true,
                padding: EdgeInsets.all(16),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final data = messages[index].data();
                  final isMine = data['senderEmail'] == currentEmail;
                  return Align(
                    alignment: isMine
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.sizeOf(context).width * .72,
                      ),
                      margin: EdgeInsets.only(bottom: 8),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isMine ? AppColors.cyan : AppColors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        data['message'] ?? '',
                        style: TextStyle(
                          color: isMine ? AppColors.white : AppColors.grey,
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            child: Row(
              children: [
                IconButton(
                  tooltip: 'Back to users',
                  onPressed: () {
                    setState(() {
                      _selectedEmail = null;
                    });
                  },
                  icon: Icon(Icons.people),
                ),
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    minLines: 1,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: 'Message',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                IconButton.filled(
                  onPressed: () async {
                    final text = _messageController.text.trim();
                    if (text.isEmpty) return;
                    _messageController.clear();
                    await FirebaseFirestoreService.sendMessage(
                      senderEmail: currentEmail,
                      receiverEmail: otherEmail,
                      message: text,
                    );
                  },
                  icon: Icon(Icons.send),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
