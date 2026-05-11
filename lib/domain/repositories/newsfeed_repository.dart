import 'package:ezycourse/domain/entities/post_entity.dart';

abstract class NewsfeedRepository {
  Future<List<PostEntity>> getPosts();
}
