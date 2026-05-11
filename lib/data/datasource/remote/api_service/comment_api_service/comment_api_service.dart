import 'package:ezycourse/data/dtos/comment/comment_dto.dart';

abstract class CommentApiService {
  Future<List<CommentDto>> getComments(int feedId);

  Future<void> createComment({
    required int feedId,
    required String commentTxt,
  });
}
