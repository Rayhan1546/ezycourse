class CommentEntity {
  final int id;
  final int feedId;
  final String userName;
  final String? userAvatar;
  final String commentText;
  final String createdAt;
  final int likeCount;
  final int replyCount;
  final bool isLiked;
  final List<CommentEntity> replies;

  const CommentEntity({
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
}
