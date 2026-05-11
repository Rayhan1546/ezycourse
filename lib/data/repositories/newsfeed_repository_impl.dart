import 'package:ezycourse/data/datasource/remote/api_service/newsfeed_api_service/newsfeed_api_service.dart';
import 'package:ezycourse/domain/entities/newsfeed/create_post_entity.dart';
import 'package:ezycourse/domain/entities/newsfeed/post_entity.dart';
import 'package:ezycourse/domain/repositories/newsfeed_repository.dart';

class NewsfeedRepositoryImpl implements NewsfeedRepository {
  final NewsfeedApiService _newsfeedApiService;

  NewsfeedRepositoryImpl(this._newsfeedApiService);

  @override
  Future<List<PostEntity>> getPosts() async {
    final dtos = await _newsfeedApiService.getPosts();
    return dtos.map((dto) => dto.toEntity()).toList();
  }

  @override
  Future<void> createPost(CreatePostEntity entity) async {
    await _newsfeedApiService.createPost(entity);
  }
}
