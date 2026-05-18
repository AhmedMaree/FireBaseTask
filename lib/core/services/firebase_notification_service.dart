import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:iti_cu/app/my_app.dart';

import '../../features/notifications/presentation/screens/notifications_screen.dart';

class FirebaseNotificationService {
  FirebaseNotificationService._();

  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    String? token = await _messaging.getToken();
    if (token != null) {
      //register in backend
      debugPrint('token $token');
    }
    _messaging.onTokenRefresh.listen((refreshToken) {
      //register in backend
      debugPrint('Refresh Token $refreshToken');
    });
    await checkPermission();
  }

  static Future<void> checkPermission() async {
    NotificationSettings settings = await _messaging.getNotificationSettings();
    if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      debugPrint('user granted provisional permission');
    } else if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      debugPrint('user authorized');
    } else {
      debugPrint('user denied');
      _messaging.requestPermission();
    }
  }

  static void handleForegroundNotification() {
    debugPrint("handleForegroundNotification");
    FirebaseMessaging.onMessage.listen((RemoteMessage remoteMessage) {
      printNotification(remoteMessage);
    });
  }

  static void handleBackgroundNotification() {
    FirebaseMessaging.onBackgroundMessage(_backgroundHandler);
  }

  static void handleOnAppTerminated() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage remoteMessage) {
      printNotification(remoteMessage);
    });
  }

  static void printNotification(RemoteMessage remoteMessage) {
    debugPrint(remoteMessage.notification!.title);
    debugPrint(remoteMessage.notification!.body);
    if (remoteMessage.data.isNotEmpty) {
      debugPrint(remoteMessage.data.toString());
      debugPrint(remoteMessage.data['data']);
    }
    showNotification(remoteMessage);
  }

  static void showNotification(RemoteMessage remoteMessage) {
    NotificationData.remoteMessage = remoteMessage;
    DarwinInitializationSettings iosNotificationInitialization =
        DarwinInitializationSettings();
    AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings('app_icon');
    InitializationSettings settings = InitializationSettings(
      android: androidInitializationSettings,
      iOS: iosNotificationInitialization,
    );
    _notificationsPlugin.initialize(
      settings: settings,
      onDidReceiveBackgroundNotificationResponse:
          _onDidBackgroundNotificationResponse,
      onDidReceiveNotificationResponse: (details) => navigate(remoteMessage),
    );
    DarwinNotificationDetails iosNotificationDetails =
        DarwinNotificationDetails();
    AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
          'iti_cu_channel_id',
          'iti_cu_channel_name',
          importance: Importance.high,
          priority: Priority.high,
        );
    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: iosNotificationDetails,
    );
    _notificationsPlugin.show(
      id: remoteMessage.hashCode,
      title: remoteMessage.notification!.title,
      body: remoteMessage.notification!.body,
      notificationDetails: notificationDetails,
    );
  }

  static void navigate(RemoteMessage remoteMessage) {
    final data = remoteMessage.data;
    if (data.isNotEmpty) {
      final context = navigationKey.currentContext;
      if (context == null || !context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => NotificationsScreen(),
          settings: RouteSettings(arguments: data['data']),
        ),
      );
    }
  }
}

@pragma('vm:entry-point')
Future<void> _backgroundHandler(RemoteMessage remoteMessage) async {
  FirebaseNotificationService.printNotification(remoteMessage);
}

void _onDidBackgroundNotificationResponse(NotificationResponse details) {
  if (NotificationData.remoteMessage != null) {
    FirebaseNotificationService.navigate(NotificationData.remoteMessage!);
  }
}

class NotificationData {
  static RemoteMessage? remoteMessage;
}
