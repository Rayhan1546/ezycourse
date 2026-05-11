import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:ezycourse/core/widgets/app_text_field.dart';
import 'package:ezycourse/data/dtos/newsfeed/create_post_dto.dart';
import 'package:flutter/material.dart';

class CreatePostTextFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final int selectedGradientIndex;

  const CreatePostTextFieldWidget({
    super.key,
    required this.controller,
    required this.selectedGradientIndex,
  });

  bool get _hasGradient => selectedGradientIndex >= 0;

  bool get _isWhiteGradient => selectedGradientIndex == 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = _hasGradient && !_isWhiteGradient
        ? Colors.white
        : theme.primaryColor;
    final hintColor = _hasGradient && !_isWhiteGradient
        ? Colors.white70
        : AppColors.grey400;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      constraints: const BoxConstraints(minHeight: 140),
      decoration: BoxDecoration(
        gradient: _hasGradient
            ? CreatePostDto.gradientsColor[selectedGradientIndex]
            : null,
        color: _hasGradient ? null : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: _hasGradient ? null : Border.all(color: AppColors.grey200),
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: theme.primaryColor.withAlpha(60),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: AppTextField(
          controller: controller,
          hint: "What's on your mind?",
          maxLines: null,
          minLines: 5,
          style: theme.textTheme.bodyLarge?.copyWith(color: textColor),
          decoration: InputDecoration(
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.all(16),
            hintStyle: theme.textTheme.bodyLarge?.copyWith(color: hintColor),
          ),
        ),
      ),
    );
  }
}
