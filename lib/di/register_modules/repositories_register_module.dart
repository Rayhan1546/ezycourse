import 'package:ezycourse/data/datasource/local/secure_storage/secure_token_manager.dart';
import 'package:ezycourse/data/datasource/remote/api_service/auth_api_service/auth_api_service.dart';
import 'package:ezycourse/data/datasource/remote/api_service/comment_api_service/comment_api_service.dart';
import 'package:ezycourse/data/datasource/remote/api_service/newsfeed_api_service/newsfeed_api_service.dart';
import 'package:ezycourse/data/repositories/auth_repository_impl.dart';
import 'package:ezycourse/data/repositories/comment_repository_impl.dart';
import 'package:ezycourse/data/repositories/newsfeed_repository_impl.dart';
import 'package:ezycourse/di/di_module/di_module.dart';
import 'package:ezycourse/domain/repositories/auth_repository.dart';
import 'package:ezycourse/domain/repositories/comment_repository.dart';
import 'package:ezycourse/domain/repositories/newsfeed_repository.dart';

class RepositoriesRegisterModule {
  final diModule = DIModule();

  Future<void> registerRepositories() async {
    diModule.registerLazySingletonFunc<AuthRepository>(
      () => AuthRepositoryImpl(
        locator.get<AuthApiService>(),
        locator.get<SecureTokenManager>(),
      ),
    );

    diModule.registerLazySingletonFunc<NewsfeedRepository>(
      () => NewsfeedRepositoryImpl(locator.get<NewsfeedApiService>()),
    );

    diModule.registerLazySingletonFunc<CommentRepository>(
      () => CommentRepositoryImpl(locator.get<CommentApiService>()),
    );
  }
}
