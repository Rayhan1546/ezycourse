import 'package:ezycourse/data/datasource/local/secure_storage/secure_token_manager.dart';
import 'package:ezycourse/data/datasource/remote/api_service/login_api_service/login_api_service.dart';
import 'package:ezycourse/data/datasource/remote/api_service/newsfeed_api_service/newsfeed_api_service.dart';
import 'package:ezycourse/data/repositories/login_repository_impl.dart';
import 'package:ezycourse/data/repositories/newsfeed_repository_impl.dart';
import 'package:ezycourse/di/di_module/di_module.dart';
import 'package:ezycourse/domain/repositories/login_repository.dart';
import 'package:ezycourse/domain/repositories/newsfeed_repository.dart';

class RepositoriesRegisterModule {
  final diModule = DIModule();

  Future<void> registerRepositories() async {
    diModule.registerLazySingletonFunc<LoginRepository>(
      () => LoginRepositoryImpl(
        locator.get<LoginApiService>(),
        locator.get<SecureTokenManager>(),
      ),
    );

    diModule.registerLazySingletonFunc<NewsfeedRepository>(
      () => NewsfeedRepositoryImpl(locator.get<NewsfeedApiService>()),
    );
  }
}
