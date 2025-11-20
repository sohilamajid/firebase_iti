import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_firebase/features/social/posts/cubit/posts_state.dart';
import 'package:iti_firebase/services/firebase_firestore_post_service.dart';

class PostCubit extends Cubit<PostState> {
  final FirebaseFirestorePostService service;

  PostCubit(this.service) : super(PostInitial());

  void listenToPosts() {
    emit(PostLoading());

    service.getPosts().listen((posts) {
      emit(PostLoaded(posts));
    });
  }

  Future<void> addPost(String text, String userId) async {
    await service.addPost(text, userId);
  }
}
