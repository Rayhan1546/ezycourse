sealed class CreatePostState {
  final int selectedGradientIndex;

  const CreatePostState({this.selectedGradientIndex = -1});
}

class CreatePostInitial extends CreatePostState {
  const CreatePostInitial({super.selectedGradientIndex});
}

class CreatePostLoading extends CreatePostState {
  const CreatePostLoading({super.selectedGradientIndex});
}

class CreatePostSuccess extends CreatePostState {
  const CreatePostSuccess() : super(selectedGradientIndex: -1);
}

class CreatePostError extends CreatePostState {
  final String message;

  const CreatePostError({
    required this.message,
    super.selectedGradientIndex,
  });
}
