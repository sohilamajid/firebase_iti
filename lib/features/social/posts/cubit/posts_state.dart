import 'package:iti_firebase/features/social/posts/data/model/post_model.dart';

abstract class PostState {}

class PostInitial extends PostState {}

class PostLoading extends PostState {}

class PostLoaded extends PostState {
  final List<PostModel> posts;
  PostLoaded(this.posts);
}

class PostFailure extends PostState {
  final String error;
  PostFailure(this.error);
}
