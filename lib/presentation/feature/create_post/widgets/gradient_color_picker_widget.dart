import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:ezycourse/data/dtos/newsfeed/create_post_dto.dart';
import 'package:flutter/material.dart';

class GradientColorPickerWidget extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onClear;

  const GradientColorPickerWidget({
    super.key,
    required this.selectedIndex,
    required this.onSelect,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: onClear,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.grey100,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.grey300),
              ),
              child: const Icon(
                Icons.chevron_left,
                color: AppColors.grey600,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  CreatePostDto.gradientsColor.length,
                  (index) => _GradientCircle(
                    gradient: CreatePostDto.gradientsColor[index],
                    isSelected: selectedIndex == index,
                    onTap: () => onSelect(index),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GradientCircle extends StatelessWidget {
  final LinearGradient gradient;
  final bool isSelected;
  final VoidCallback onTap;

  const _GradientCircle({
    required this.gradient,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? theme.primaryColor : AppColors.grey300,
            width: isSelected ? 2.5 : 1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: gradient,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
