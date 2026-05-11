import 'package:ezycourse/domain/entities/newsfeed/post_entity.dart';

abstract class NewsfeedRepository {
  Future<List<PostEntity>> getPosts();
}
