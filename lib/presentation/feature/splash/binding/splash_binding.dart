import 'package:ezycourse/di/di_module/di_module.dart';
import 'package:ezycourse/domain/repositories/auth_repository.dart';
import 'package:ezycourse/presentation/feature/splash/viewmodel/splash_view_model.dart';

class SplashBinding {
  void injectDependencies() {
    locator.registerLazySingletonFunc<SplashViewModel>(
      () => SplashViewModel(locator.get<AuthRepository>()),
    );
  }
}
