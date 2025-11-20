import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:iti_firebase/app/my_app.dart';
import 'package:iti_firebase/services/firebase_firestore_post_service.dart';
import 'package:iti_firebase/services/firebase_notification_service.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseNotificationService.instance.initialize();
  FirebaseNotificationService.instance.handleForegroundNotifications();
  FirebaseNotificationService.instance.handleBackgroundNotifications();
  FirebaseNotificationService.instance.handleOnAppNotification();
  await FirebaseNotificationService.instance.handleOnAppTermination();

  final postService = FirebaseFirestorePostService();
  runApp(MyApp(postService: postService));
}
