import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:iti_firebase/features/social/posts/cubit/posts_cubit.dart';
import 'package:iti_firebase/features/social/posts/cubit/posts_state.dart';
import 'package:iti_firebase/features/social/posts/presentation/widgets/post_details_screen.dart';

class PostsScreen extends StatelessWidget {
  const PostsScreen({super.key});

  void showAddPostDialog(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Text("Add Post"),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(hintText: "Write something..."),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                context.read<PostCubit>().addPost(
                  controller.text,
                  FirebaseAuth.instance.currentUser!.uid,
                );
                Navigator.pop(context);
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    context.read<PostCubit>().listenToPosts();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Feed",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => showAddPostDialog(context),
      ),
      body: BlocBuilder<PostCubit, PostState>(
        builder: (context, state) {
          if (state is PostLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is PostLoaded) {
            return ListView.builder(
              itemCount: state.posts.length,
              itemBuilder: (_, i) {
                final post = state.posts[i];
                return Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Card(
                    child: ListTile(
                      title: Text(post.text),
                      subtitle: Text(
                        DateFormat(
                          'dd MMM yyyy, hh:mm a',
                        ).format(post.createdAt.toDate()),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PostDetailsScreen(post: post),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            );
          }
          return SizedBox();
        },
      ),
    );
  }
}
