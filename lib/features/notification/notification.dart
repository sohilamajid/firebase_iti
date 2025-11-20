import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key, required this.data});
  final String data;

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text(data),));
  }
}
