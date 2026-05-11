import 'package:ezycourse/data/dtos/newsfeed/create_post_dto.dart';
import 'package:ezycourse/domain/entities/newsfeed/create_post_entity.dart';
import 'package:ezycourse/domain/repositories/newsfeed_repository.dart';
import 'package:ezycourse/presentation/feature/create_post/viewmodel/create_post_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreatePostViewModel extends Cubit<CreatePostState> {
  final NewsfeedRepository _repository;

  CreatePostViewModel(this._repository) : super(const CreatePostInitial());

  void selectGradient(int index) {
    final newIndex = state.selectedGradientIndex == index ? -1 : index;
    emit(CreatePostInitial(selectedGradientIndex: newIndex));
  }

  Future<void> submitPost(String text) async {
    if (text.trim().isEmpty) return;

    final gradientIndex = state.selectedGradientIndex;
    final isBackground = gradientIndex >= 0;
    final bgColor = isBackground &&
            gradientIndex < CreatePostDto.feedBackGroundGradientColors.length
        ? CreatePostDto.feedBackGroundGradientColors[gradientIndex]
        : null;

    emit(CreatePostLoading(selectedGradientIndex: gradientIndex));
    try {
      await _repository.createPost(
        CreatePostEntity(
          feedTxt: text.trim(),
          bgColor: bgColor,
          isBackground: isBackground,
        ),
      );
      emit(const CreatePostSuccess());
    } catch (e) {
      emit(CreatePostError(
        message: e.toString(),
        selectedGradientIndex: gradientIndex,
      ));
    }
  }
}
