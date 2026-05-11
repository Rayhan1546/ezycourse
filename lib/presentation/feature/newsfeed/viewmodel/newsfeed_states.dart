import 'package:ezycourse/domain/entities/newsfeed/post_entity.dart';

sealed class NewsfeedState {}

class NewsfeedInitial extends NewsfeedState {}

class NewsfeedLoading extends NewsfeedState {}

class NewsfeedLoaded extends NewsfeedState {
  final List<PostEntity> posts;

  NewsfeedLoaded(this.posts);
}

class NewsfeedError extends NewsfeedState {
  final String message;
  NewsfeedError(this.message);
}
