import 'package:ezycourse/di/di_module/di_module.dart';
import 'package:ezycourse/domain/repositories/newsfeed_repository.dart';
import 'package:ezycourse/presentation/feature/newsfeed/viewmodel/newsfeed_view_model.dart';

class NewsfeedBinding {
  void injectDependencies() {
    locator.registerLazySingletonFunc<NewsfeedViewModel>(
      () => NewsfeedViewModel(locator.get<NewsfeedRepository>()),
    );
  }
}
