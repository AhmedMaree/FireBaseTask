import 'package:firebase_auth/firebase_auth.dart';
import 'package:iti_cu/core/services/firebase_firestore_service.dart';
import 'package:iti_cu/core/services/firebase_user_status.dart';

class FirebaseAuthService {
  FirebaseAuthService._();

  static final FirebaseAuth _instant = FirebaseAuth.instance;

  static User? getCurrentUser() {
    return _instant.currentUser;
  }

  Future<void> signInAnon() async {
    await FirebaseAuth.instance.signInAnonymously();
  }

  //login
  static Future<User?> login(String email, String password) async {
    UserCredential userCredential = await _instant.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    if (userCredential.user != null) {
      await FirebaseFirestoreService.ensureUserData(
        uid: userCredential.user!.uid,
        email: userCredential.user!.email!,
        name: userCredential.user!.displayName,
      );
      return userCredential.user!;
    }
    return null;
  }

  //register
  static Future<User?> register(String email, String password) async {
    UserCredential userCredential = await _instant
        .createUserWithEmailAndPassword(email: email, password: password);
    if (userCredential.user != null) {
      await FirebaseFirestoreService.ensureUserData(
        uid: userCredential.user!.uid,
        email: userCredential.user!.email!,
        name: userCredential.user!.displayName,
      );
      return userCredential.user!;
    }
    return null;
  }

  //logout
  static Future<void> logout() async {
    final user = _instant.currentUser;
    if (user != null) {
      await FirebaseUserStatus.setOffline(user.uid);
    }
    await _instant.signOut();
  }
}
