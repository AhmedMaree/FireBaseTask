import 'package:firebase_database/firebase_database.dart';

class FirebaseUserStatus {
  FirebaseUserStatus._();

  static final userStatus = FirebaseDatabase.instance.ref();
  static final connectionStatus = FirebaseDatabase.instance.ref(
    ".info/connected",
  );

  //online status
  static Future<void> setOnline(String userId) async {
    userStatus.child("status").child(userId).set({
      "online": true,
      "last_seen": ServerValue.timestamp,
    });
  }

  //offline status
  static Future<void> setOffline(String userId) async {
    await userStatus.child("status").child(userId).set({
      "online": false,
      "last_seen": ServerValue.timestamp,
    });
  }

  //get user status
  static Stream<DatabaseEvent> getStatus(String userId) {
    return userStatus.child("status").child(userId).onValue;
  }
}
