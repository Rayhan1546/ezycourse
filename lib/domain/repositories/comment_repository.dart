import 'package:ezycourse/domain/entities/comment/comment_entity.dart';

abstract class CommentRepository {
  Future<List<CommentEntity>> getComments(int feedId);

  Future<void> createComment({
    required int feedId,
    required String commentTxt,
  });
}
