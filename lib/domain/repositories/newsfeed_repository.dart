import 'package:ezycourse/domain/entities/newsfeed/create_post_entity.dart';
import 'package:ezycourse/domain/entities/newsfeed/post_entity.dart';

abstract class NewsfeedRepository {
  Future<List<PostEntity>> getPosts();

  Future<void> createPost(CreatePostEntity entity);
}
