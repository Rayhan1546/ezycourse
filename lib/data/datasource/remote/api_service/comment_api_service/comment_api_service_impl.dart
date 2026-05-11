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
}
