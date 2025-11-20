import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:iti_firebase/features/social/comments/cubit/comments_cubit.dart';
import 'package:iti_firebase/features/social/comments/cubit/comments_state.dart';
import 'package:iti_firebase/features/social/posts/data/model/post_model.dart';
import 'package:iti_firebase/services/firebase_auth_service.dart';

class PostDetailsScreen extends StatelessWidget {
  final PostModel post;

  PostDetailsScreen({super.key, required this.post});

  final commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    context.read<CommentsCubit>().listenToComments(post.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Post Details",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          Card(
            child: ListTile(
              title: Text(post.text),
              subtitle: Text(
                DateFormat(
                  'dd MMM yyyy, hh:mm a',
                ).format(post.createdAt.toDate()),
              ),
            ),
          ),
          SizedBox(height: 50),
          Text("Comments:", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Expanded(
            child: BlocBuilder<CommentsCubit, CommentsState>(
              builder: (context, state) {
                if (state is CommentsLoading) {
                  return Center(child: CircularProgressIndicator());
                }
                if (state is CommentsLoaded) {
                  return ListView.builder(
                    itemCount: state.comments.length,
                    itemBuilder: (_, i) {
                      final comment = state.comments[i];
                      return Card(
                        child: ListTile(
                          title: Text(comment.comment),
                          subtitle: Text(
                            DateFormat(
                              'dd MMM yyyy, hh:mm a',
                            ).format(comment.createdAt.toDate()),
                          ),
                        ),
                      );
                    },
                  );
                }
                return SizedBox();
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: commentController,
                    decoration: InputDecoration(hintText: "Write a comment..."),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: () {
                    context.read<CommentsCubit>().addComment(
                      post.id,
                      commentController.text,
                      FirebaseAuth.instance.currentUser!.uid,
                      FirebaseAuthService.instance.getCurrentUser()?.email ??
                          "",
                    );
                    commentController.clear();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
