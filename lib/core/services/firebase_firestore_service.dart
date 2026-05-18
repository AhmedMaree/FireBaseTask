import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:iti_cu/core/common_model/app_user.dart';

class FirebaseFirestoreService {
  FirebaseFirestoreService._();

  static final FirebaseFirestore _instance = FirebaseFirestore.instance;
  static CollectionReference<Map<String, dynamic>> get _users =>
      _instance.collection("users");
  static CollectionReference<Map<String, dynamic>> get _chats =>
      _instance.collection("chats");

  //save user data
  static Future<void> saveUserData(AppUser user) async {
    await _users.doc(user.uid).set(user.toMap(), SetOptions(merge: true));
  }

  static Future<void> updateUserData(AppUser user) async {
    await _users.doc(user.uid).update(user.toMap());
  }

  static Future<AppUser> getUserData(String uid) async {
    final docSnapshot = await _users.doc(uid).get();
    final userData = docSnapshot.data();
    if (userData == null) {
      throw FirebaseException(
        plugin: 'cloud_firestore',
        message: 'User data not found',
      );
    }

    return AppUser.fromMap(userData);
  }

  static Future<void> ensureUserData({
    required String uid,
    required String email,
    String? name,
  }) async {
    final docRef = _users.doc(uid);
    final docSnapshot = await docRef.get();
    final existingName = docSnapshot.data()?['name'] as String?;
    final fallbackName = email.split('@').first;

    await docRef.set({
      "name": (existingName?.trim().isNotEmpty ?? false)
          ? existingName
          : (name?.trim().isNotEmpty ?? false)
          ? name!.trim()
          : fallbackName,
      "phone": docSnapshot.data()?['phone'] ?? '',
      "address": docSnapshot.data()?['address'] ?? '',
      "email": email,
      "uid": uid,
    }, SetOptions(merge: true));
  }

  static Stream<List<AppUser>> getUsersExcept(String currentUserId) {
    return _users.snapshots().map(
      (snapshot) => snapshot.docs
          .where((doc) => doc.id != currentUserId)
          .map((doc) => AppUser.fromMap(doc.data()))
          .toList(),
    );
  }

  static String getChatId(String email1, String email2) {
    final emails = [email1.trim().toLowerCase(), email2.trim().toLowerCase()]
      ..sort();
    return emails.join('_');
  }

  static Future<void> sendMessage({
    required String senderEmail,
    required String receiverEmail,
    required String message,
  }) async {
    final chatId = getChatId(senderEmail, receiverEmail);
    final trimmedMessage = message.trim();
    if (trimmedMessage.isEmpty) return;

    await _chats.doc(chatId).set({
      'members': [senderEmail.toLowerCase(), receiverEmail.toLowerCase()],
      'updatedAt': FieldValue.serverTimestamp(),
      'lastMessage': trimmedMessage,
    }, SetOptions(merge: true));

    await _chats.doc(chatId).collection('messages').add({
      'senderEmail': senderEmail.toLowerCase(),
      'receiverEmail': receiverEmail.toLowerCase(),
      'message': trimmedMessage,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> getMessages({
    required String currentEmail,
    required String otherEmail,
  }) {
    final chatId = getChatId(currentEmail, otherEmail);
    return _chats
        .doc(chatId)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }
}
