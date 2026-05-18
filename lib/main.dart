import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:iti_cu/core/services/firebase_notification_service.dart';

import 'app/firebase_options.dart';
import 'app/my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseDatabase.instance.setPersistenceEnabled(true);
  // await FirebaseAuth.instance.signInAnonymously();
  FirebaseNotificationService.init();
  FirebaseNotificationService.handleForegroundNotification();
  FirebaseNotificationService.handleBackgroundNotification();
  FirebaseNotificationService.handleOnAppTerminated();
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  runApp(const MyApp());
}

/*
Firestore: offline automatic
Realtime : manual : setPersistenceEnabled
 */
