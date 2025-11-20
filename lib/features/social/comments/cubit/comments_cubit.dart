import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_firebase/features/social/comments/cubit/comments_state.dart';
import 'package:iti_firebase/services/firebase_firestore_post_service.dart';


class CommentsCubit extends Cubit<CommentsState> {
  final FirebaseFirestorePostService service;

  CommentsCubit(this.service) : super(CommentsInitial());

  void listenToComments(String postId) {
    emit(CommentsLoading());

    service.getComments(postId).listen((comments) {
      emit(CommentsLoaded(comments));
    });
  }

  Future<void> addComment(String postId, String text, String userId , String userEmail) async {
    await service.addComment(postId, text, userId , userEmail );
  }
}
