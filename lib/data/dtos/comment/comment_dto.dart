import 'package:ezycourse/domain/entities/comment/comment_entity.dart';

class CommentDto {
  final int id;
  final int feedId;
  final String userName;
  final String? userAvatar;
  final String commentText;
  final String createdAt;
  final int likeCount;
  final int replyCount;
  final bool isLiked;
  final List<CommentDto> replies;

  const CommentDto({
    required this.id,
    required this.feedId,
    required this.userName,
    this.userAvatar,
    required this.commentText,
    required this.createdAt,
    required this.likeCount,
    required this.replyCount,
    required this.isLiked,
    required this.replies,
  });

  factory CommentDto.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>?;
    final repliesJson = json['replies'] as List<dynamic>? ?? [];

    return CommentDto(
      id: json['id'] as int,
      feedId: json['feed_id'] as int,
      userName: user?['full_name'] ?? 'Unknown',
      userAvatar: user?['profile_pic'] as String?,
      commentText: json['comment_txt'] ?? '',
      createdAt: _formatDate(json['created_at'] ?? ''),
      likeCount: json['like_count'] ?? 0,
      replyCount: json['reply_count'] ?? 0,
      isLiked: json['commentlike'] != null,
      replies: repliesJson
          .map((e) => CommentDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  static String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays >= 365) {
        return '${(difference.inDays / 365).floor()}y';
      } else if (difference.inDays >= 30) {
        return '${(difference.inDays / 30).floor()}mo';
      } else if (difference.inDays > 0) {
        return '${difference.inDays}d';
      } else if (difference.inHours > 0) {
        return '${difference.inHours}h';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes}m';
      } else {
        return 'Just now';
      }
    } catch (_) {
      return dateStr;
    }
  }

  CommentEntity toEntity() => CommentEntity(
        id: id,
        feedId: feedId,
        userName: userName,
        userAvatar: userAvatar,
        commentText: commentText,
        createdAt: createdAt,
        likeCount: likeCount,
        replyCount: replyCount,
        isLiked: isLiked,
        replies: replies.map((r) => r.toEntity()).toList(),
      );
}
