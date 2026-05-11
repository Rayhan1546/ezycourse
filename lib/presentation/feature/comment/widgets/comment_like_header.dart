import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CommentLikeHeader extends StatelessWidget {
  final int likeCount;

  const CommentLikeHeader({super.key, required this.likeCount});

  @override
  Widget build(BuildContext context) {
    if (likeCount == 0) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final label = likeCount == 1 ? 'You' : 'You and ${likeCount - 1} other';

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Row(
        children: [
          const Icon(Icons.favorite, color: AppColors.reactionLove, size: 20),
          const SizedBox(width: 8),
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: theme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
