import 'package:cloud_firestore/cloud_firestore.dart';

class CommentModel {
  final String id;
  final String comment;
  final String userId;
  final String userEmail;
  final Timestamp createdAt;

  CommentModel({
    required this.id,
    required this.comment,
    required this.userId,
    required this.userEmail,
    required this.createdAt,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json, String docId) {
    return CommentModel(
      id: docId,
      comment: json['comment'],
      userId: json['userId'],
      userEmail: json["userEmail"] ?? '',
      createdAt: json['createdAt'],
    );
  }
}
