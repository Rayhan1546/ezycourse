class CreatePostEntity {
  final String feedTxt;
  final String? bgColor;
  final bool isBackground;

  const CreatePostEntity({
    required this.feedTxt,
    this.bgColor,
    this.isBackground = false,
  });
}
