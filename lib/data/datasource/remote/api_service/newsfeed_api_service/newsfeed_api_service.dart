import 'package:ezycourse/data/dtos/newsfeed/post_dto.dart';

abstract class NewsfeedApiService {
  Future<List<PostDto>> getPosts();
}
