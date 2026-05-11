class PostEntity {
  final int id;
  final String userName;
  final String? userAvatar;
  final String content;
  final String? imageUrl;
  final String createdAt;
  final int likeCount;
  final int commentCount;
  final bool isLiked;

  const PostEntity({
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
}
