import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:ezycourse/domain/entities/newsfeed/post_entity.dart';
import 'package:ezycourse/presentation/feature/comment/view/comment_bottom_sheet.dart';
import 'package:flutter/material.dart';

class PostCardWidget extends StatelessWidget {
  final PostEntity post;

  const PostCardWidget({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PostHeader(post: post),
          const Divider(height: 1),
          _PostBody(post: post, theme: theme),
          const Divider(height: 1),
          _PostActions(post: post),
        ],
      ),
    );
  }
}

class _PostHeader extends StatelessWidget {
  final PostEntity post;
  const _PostHeader({required this.post});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
      child: Row(
        children: [
          _Avatar(imageUrl: post.userAvatar, size: 40),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.userName,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: theme.primaryColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(post.createdAt, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: AppColors.grey500),
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}

class _PostBody extends StatelessWidget {
  final PostEntity post;
  final ThemeData theme;
  const _PostBody({required this.post, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (post.content.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: Text(
              post.content,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.primaryColor,
              ),
            ),
          ),
        if (post.imageUrl != null)
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.network(
              post.imageUrl!,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
          ),
        if (post.likeCount > 0 || post.commentCount > 0)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (post.likeCount > 0)
                  Row(
                    children: [
                      _ReactionBubble(
                        icon: Icons.thumb_up,
                        color: AppColors.reactionLike,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        post.likeCount > 1
                            ? 'You and ${post.likeCount - 1} other'
                            : '${post.likeCount}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  )
                else
                  const SizedBox.shrink(),
                if (post.commentCount > 0)
                  Text(
                    '${post.commentCount} Comments',
                    style: theme.textTheme.bodySmall,
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _PostActions extends StatelessWidget {
  final PostEntity post;
  const _PostActions({required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: TextButton.icon(
              onPressed: () {},
              icon: Icon(
                post.isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                size: 18,
                color: post.isLiked
                    ? AppColors.reactionLike
                    : AppColors.grey600,
              ),
              label: Text(
                'Like',
                style: TextStyle(
                  color: post.isLiked
                      ? AppColors.reactionLike
                      : AppColors.grey600,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          Expanded(
            child: TextButton.icon(
              onPressed: () => showCommentBottomSheet(
                context,
                feedId: post.id,
                likeCount: post.likeCount,
              ),
              icon: const Icon(
                Icons.chat_bubble_outline,
                size: 18,
                color: AppColors.grey600,
              ),
              label: const Text(
                'Comment',
                style: TextStyle(
                  color: AppColors.grey600,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReactionBubble extends StatelessWidget {
  final IconData icon;
  final Color color;
  const _ReactionBubble({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Icon(icon, size: 12, color: Colors.white),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String? imageUrl;
  final double size;
  const _Avatar({this.imageUrl, required this.size});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: AppColors.grey200,
      backgroundImage: imageUrl != null ? NetworkImage(imageUrl!) : null,
      child: imageUrl == null
          ? Icon(Icons.person, size: size * 0.6, color: AppColors.grey400)
          : null,
    );
  }
}
