import 'package:ezycourse/domain/entities/newsfeed/post_entity.dart';

class PostDto {
  final int id;
  final String userName;
  final String? userAvatar;
  final String content;
  final String? imageUrl;
  final String createdAt;
  final int likeCount;
  final int commentCount;
  final bool isLiked;

  const PostDto({
    required this.id,
    required this.userName,
    this.userAvatar,
    required this.content,
    this.imageUrl,
    required this.createdAt,
    required this.likeCount,
    required this.commentCount,
    required this.isLiked,
  });

  factory PostDto.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>?;
    final files = json['files'] as List<dynamic>?;
    String? imageUrl;
    
    if (files != null && files.isNotEmpty) {
      final firstFile = files[0] as Map<String, dynamic>;
      if (firstFile['type'] == 'image') {
        imageUrl = firstFile['fileLoc'] as String?;
      }
    }

    return PostDto(
      id: json['id'] as int,
      userName: user?['full_name'] ?? json['name'] ?? 'Unknown',
      userAvatar: user?['profile_pic'] ?? json['pic'],
      content: json['feed_txt'] ?? '',
      imageUrl: imageUrl,
      createdAt: _formatDate(json['created_at'] ?? ''),
      likeCount: json['like_count'] ?? 0,
      commentCount: json['comment_count'] ?? 0,
      isLiked: json['like'] != null,
    );
  }

  static String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays > 0) {
        return '${difference.inDays} days ago';
      } else if (difference.inHours > 0) {
        return '${difference.inHours} hours ago';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes} minutes ago';
      } else {
        return 'Just now';
      }
    } catch (e) {
      return dateStr;
    }
  }

  PostEntity toEntity() => PostEntity(
        id: id,
        userName: userName,
        userAvatar: userAvatar,
        content: content,
        imageUrl: imageUrl,
        createdAt: createdAt,
        likeCount: likeCount,
        commentCount: commentCount,
        isLiked: isLiked,
      );
}
