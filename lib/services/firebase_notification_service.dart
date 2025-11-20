import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:iti_firebase/app/my_app.dart';
import 'package:iti_firebase/core/utils/context_extension.dart';
import 'package:iti_firebase/features/notification/notification.dart';

class FirebaseNotificationService {
  FirebaseNotificationService._();

  static final FirebaseNotificationService instance =
      FirebaseNotificationService._();
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    String? token = await _firebaseMessaging.getToken();
    if (token != null) {
      // register the token with your backend if needed
      debugPrint("Firebase Messaging Token: $token");
    }
    _firebaseMessaging.onTokenRefresh.listen((refreshToken) {
      // update the token with your backend if needed
      debugPrint("Firebase Messaging Refreshed Token: $refreshToken");
    });
    await checkPermission();
  }

  void handleForegroundNotifications() {
    FirebaseMessaging.onMessage.listen((RemoteMessage remoteMessage) {
      showNotification(remoteMessage);
      debugPrint(
        "Foreground notification title received: ${remoteMessage.notification?.title}",
      );
      debugPrint(
        "Message notification body received: ${remoteMessage.notification?.body}",
      );
      if (remoteMessage.data.isNotEmpty) {
        debugPrint("Message data payload: ${remoteMessage.data}");
      }
    });
  }

  Future<void> handleOnAppTermination() async {
    RemoteMessage? remoteMessage = await _firebaseMessaging.getInitialMessage();
    if (remoteMessage != null) {
      if (remoteMessage.data.isNotEmpty) {
        debugPrint(
          "App terminated notification data payload: ${remoteMessage.data}",
        );
      }
    }
  }

  void handleOnAppNotification() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage remoteMessage) {
      if (remoteMessage.data.isNotEmpty) {
        debugPrint(
          "App terminated notification data payload: ${remoteMessage.data}",
        );
        navigateTo(remoteMessage);
      }
    });
  }

  void handleBackgroundNotifications() {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  Future<void> checkPermission() async {
    NotificationSettings settings = await _firebaseMessaging
        .requestPermission();
    debugPrint("User granted permission: ${settings.authorizationStatus}");

    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  }

  void showNotification(RemoteMessage remoteMessage) {
    DarwinInitializationSettings iosInitializationSettings =
        DarwinInitializationSettings();
    AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings('app_icon');
    InitializationSettings initializationSettings = InitializationSettings(
      android: androidInitializationSettings,
      iOS: iosInitializationSettings,
    );
    flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) {
        navigateTo(remoteMessage);
      },
      onDidReceiveBackgroundNotificationResponse:
          _onDidReceiveBackgroundNotificationResponse,
    );

    //show local notification details
    DarwinNotificationDetails iosNotificationDetails =
        DarwinNotificationDetails();
    AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
          'tanta_notification_id',
          'tanta_notification_name',
        );
    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: iosNotificationDetails,
    );
    flutterLocalNotificationsPlugin.show(
      remoteMessage.notification.hashCode,
      remoteMessage.notification?.title,
      remoteMessage.notification?.body,
      notificationDetails,
    );
  }
}

void navigateTo(RemoteMessage remoteMessage) {
  BuildContext? currentContext = navigatorKey.currentContext;
  if (currentContext != null) {
    currentContext.navigateTo(
      NotificationScreen(data: remoteMessage.data['data']),
    );
  }
}

//top level function
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  GlobalMessage.remoteMessage = message;
  debugPrint("Handling a background message: ${message.notification?.title}");
  debugPrint("Handling a background message: ${message.notification?.body}");
  if (message.data.isNotEmpty) {
    debugPrint("Handling a background message: ${message.data}");
  }
}

void _onDidReceiveBackgroundNotificationResponse(NotificationResponse details) {
  if (GlobalMessage.remoteMessage != null) {
    navigateTo(GlobalMessage.remoteMessage!);
  }
}

class GlobalMessage {
  static RemoteMessage? remoteMessage;
}
