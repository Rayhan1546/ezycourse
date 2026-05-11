import 'package:dio/dio.dart';
import 'package:ezycourse/data/datasource/remote/api_client/ezycourse_api_client.dart';
import 'package:ezycourse/data/datasource/remote/api_service/comment_api_service/comment_api_service.dart';
import 'package:ezycourse/data/dtos/comment/comment_dto.dart';

class CommentApiServiceImpl implements CommentApiService {
  final EzyCourseApiClient _apiClient;

  CommentApiServiceImpl(this._apiClient);

  @override
  Future<List<CommentDto>> getComments(int feedId) async {
    final data = await _apiClient.get<List<dynamic>>(
      'student/comment/getComment/$feedId',
      queryParameters: {'more': 'null'},
    );

    return data
        .map((e) => CommentDto.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> createComment({
    required int feedId,
    required String commentTxt,
  }) async {
    await _apiClient.post<dynamic>(
      'student/comment/createComment',
      data: FormData.fromMap({
        'feed_id': feedId.toString(),
        'feed_user_id': '',
        'comment_txt': commentTxt,
        'commentSource': 'COMMUNITY',
      }),
    );
  }
}
