import 'package:ezycourse/domain/entities/comment/comment_entity.dart';

sealed class CommentState {}

class CommentInitial extends CommentState {}

class CommentLoading extends CommentState {}

class CommentLoaded extends CommentState {
  final List<CommentEntity> comments;

  CommentLoaded(this.comments);
}

class CommentSubmitting extends CommentState {
  final List<CommentEntity> comments;

  CommentSubmitting({required this.comments});
}

class CommentError extends CommentState {
  final String message;

  CommentError(this.message);
}
