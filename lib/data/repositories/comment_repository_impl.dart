import 'package:ezycourse/data/datasource/remote/api_service/comment_api_service/comment_api_service.dart';
import 'package:ezycourse/domain/entities/comment/comment_entity.dart';
import 'package:ezycourse/domain/repositories/comment_repository.dart';

class CommentRepositoryImpl implements CommentRepository {
  final CommentApiService _commentApiService;

  CommentRepositoryImpl(this._commentApiService);

  @override
  Future<List<CommentEntity>> getComments(int feedId) async {
    final dtos = await _commentApiService.getComments(feedId);

    return dtos.map((dto) => dto.toEntity()).toList();
  }

  @override
  Future<void> createComment({
    required int feedId,
    required String commentTxt,
  }) async {
    await _commentApiService.createComment(
      feedId: feedId,
      commentTxt: commentTxt,
    );
  }
}
