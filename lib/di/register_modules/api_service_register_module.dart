import 'package:ezycourse/data/datasource/local/secure_storage/secure_token_manager.dart';
import 'package:ezycourse/data/datasource/remote/api_client/ezycourse_api_client.dart';
import 'package:ezycourse/data/datasource/remote/api_service/auth_api_service/auth_api_service.dart';
import 'package:ezycourse/data/datasource/remote/api_service/auth_api_service/auth_api_service_impl.dart';
import 'package:ezycourse/data/datasource/remote/api_service/comment_api_service/comment_api_service.dart';
import 'package:ezycourse/data/datasource/remote/api_service/comment_api_service/comment_api_service_impl.dart';
import 'package:ezycourse/data/datasource/remote/api_service/newsfeed_api_service/newsfeed_api_service.dart';
import 'package:ezycourse/data/datasource/remote/api_service/newsfeed_api_service/newsfeed_api_service_impl.dart';
import 'package:ezycourse/di/di_module/di_module.dart';

class ApiServiceRegisterModule {
  final diModule = DIModule();

  Future<void> registerApiServices() async {
    diModule.registerLazySingletonFunc<EzyCourseApiClient>(
      () => EzyCourseApiClient(
        secureTokenManager: locator.get<SecureTokenManager>(),
      ),
    );

    diModule.registerLazySingletonFunc<AuthApiService>(
      () => AuthApiServiceImpl(locator.get<EzyCourseApiClient>()),
    );

    diModule.registerLazySingletonFunc<NewsfeedApiService>(
      () => NewsfeedApiServiceImpl(locator.get<EzyCourseApiClient>()),
    );

    diModule.registerLazySingletonFunc<CommentApiService>(
      () => CommentApiServiceImpl(locator.get<EzyCourseApiClient>()),
    );
  }
}
