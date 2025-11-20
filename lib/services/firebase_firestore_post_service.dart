import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:iti_firebase/features/social/comments/data/model/comment_model.dart';
import 'package:iti_firebase/features/social/posts/data/model/post_model.dart';

class FirebaseFirestorePostService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get postsRef =>
      _firestore.collection("posts");

  Stream<List<PostModel>> getPosts() {
    return postsRef
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => PostModel.fromJson(doc.data() as Map<String, dynamic>, doc.id))
        .toList());
  }

  Future<void> addPost(String text, String userId) async {
    await postsRef.add({
      "text": text,
      "userId": userId,
      "createdAt": Timestamp.now(),
    });
  }

  Stream<List<CommentModel>> getComments(String postId) {
    return postsRef
        .doc(postId)
        .collection("comments")
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => CommentModel.fromJson(doc.data(), doc.id))
        .toList());
  }

  Future<void> addComment(String postId, String commentText, String userId , String userEmail) async {
    await postsRef.doc(postId).collection("comments").add({
      "comment": commentText,
      "userId": userId,
      "userEmail": userEmail,
      "createdAt": Timestamp.now(),
    });
  }
}
