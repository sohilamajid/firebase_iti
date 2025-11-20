import 'package:cloud_firestore/cloud_firestore.dart';

class PostModel {
  final String id;
  final String text;
  final String userId;
  final Timestamp createdAt;

  PostModel({
    required this.id,
    required this.text,
    required this.userId,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    "text": text,
    "userId": userId,
    "createdAt": createdAt,
  };

  static PostModel fromJson(Map<String, dynamic> json, String id) {
    return PostModel(
      id: id,
      text: json["text"] ?? "",
      userId: json["userId"] ?? "",
      createdAt: json["createdAt"] ?? Timestamp.now(),
    );
  }
}

