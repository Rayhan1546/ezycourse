import 'package:ezycourse/di/di_module/di_module.dart';
import 'package:ezycourse/domain/repositories/newsfeed_repository.dart';
import 'package:ezycourse/presentation/feature/create_post/viewmodel/create_post_view_model.dart';

class CreatePostBinding {
  void injectDependencies() {
    locator.registerLazySingletonFunc<CreatePostViewModel>(
      () => CreatePostViewModel(locator.get<NewsfeedRepository>()),
    );
  }
}
