import 'package:ezycourse/domain/repositories/comment_repository.dart';
import 'package:ezycourse/presentation/feature/comment/viewmodel/comment_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CommentViewModel extends Cubit<CommentState> {
  final CommentRepository _commentRepository;
  int? _feedId;

  CommentViewModel(this._commentRepository) : super(CommentInitial());

  Future<void> getComments(int feedId) async {
    _feedId = feedId;
    emit(CommentLoading());
    try {
      final comments = await _commentRepository.getComments(feedId);
      emit(CommentLoaded(comments));
    } catch (e) {
      emit(CommentError(e.toString()));
    }
  }

  Future<void> createComment(String commentTxt) async {
    if (_feedId == null || commentTxt.trim().isEmpty) return;

    emit(CommentSubmitting(
      comments: state is CommentLoaded
          ? (state as CommentLoaded).comments
          : [],
    ));

    try {
      await _commentRepository.createComment(
        feedId: _feedId!,
        commentTxt: commentTxt.trim(),
      );
      await _refreshComments();
    } catch (e) {
      emit(CommentError(e.toString()));
    }
  }

  Future<void> _refreshComments() async {
    if (_feedId == null) return;
    try {
      final comments = await _commentRepository.getComments(_feedId!);
      emit(CommentLoaded(comments));
    } catch (e) {
      emit(CommentError(e.toString()));
    }
  }
}
