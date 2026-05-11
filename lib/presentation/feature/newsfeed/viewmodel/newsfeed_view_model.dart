import 'package:ezycourse/domain/repositories/newsfeed_repository.dart';
import 'package:ezycourse/presentation/feature/newsfeed/viewmodel/newsfeed_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewsfeedViewModel extends Cubit<NewsfeedState> {
  final NewsfeedRepository _newsfeedRepository;

  NewsfeedViewModel(this._newsfeedRepository) : super(NewsfeedInitial());

  Future<void> getPosts() async {
    emit(NewsfeedLoading());
    try {
      final posts = await _newsfeedRepository.getPosts();
      emit(NewsfeedLoaded(posts));
    } catch (e) {
      emit(NewsfeedError(e.toString()));
    }
  }
}
