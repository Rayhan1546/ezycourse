import 'package:ezycourse/domain/repositories/comment_repository.dart';
import 'package:ezycourse/presentation/feature/comment/viewmodel/comment_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CommentViewModel extends Cubit<CommentState> {
  final CommentRepository _commentRepository;

  CommentViewModel(this._commentRepository) : super(CommentInitial());

  Future<void> getComments(int feedId) async {
    emit(CommentLoading());
    try {
      final comments = await _commentRepository.getComments(feedId);
      emit(CommentLoaded(comments));
    } catch (e) {
      emit(CommentError(e.toString()));
    }
  }
}
