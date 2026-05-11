import 'package:ezycourse/data/dtos/newsfeed/post_dto.dart';
import 'package:ezycourse/domain/entities/newsfeed/create_post_entity.dart';

abstract class NewsfeedApiService {
  Future<List<PostDto>> getPosts();

  Future<void> createPost(CreatePostEntity entity);
}
