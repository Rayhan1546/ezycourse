import 'package:dio/dio.dart';
import 'package:ezycourse/data/datasource/remote/api_client/ezycourse_api_client.dart';
import 'package:ezycourse/data/datasource/remote/api_service/newsfeed_api_service/newsfeed_api_service.dart';
import 'package:ezycourse/data/dtos/newsfeed/post_dto.dart';

class NewsfeedApiServiceImpl implements NewsfeedApiService {
  final EzyCourseApiClient _apiClient;

  NewsfeedApiServiceImpl(this._apiClient);

  @override
  Future<List<PostDto>> getPosts() async {
    final data = await _apiClient.post<List<dynamic>>(
      'teacher/community/getFeed?status=feed',
      data: FormData.fromMap({
        'community_id': '2914',
        'space_id': '5883',
        'more': '',
      }),
    );

    return data.map((e) => PostDto.fromJson(e as Map<String, dynamic>)).toList();
  }
}
