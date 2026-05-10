import 'package:ezycourse/di/di_module/di_module.dart';
import 'package:ezycourse/domain/repositories/login_repository.dart';
import 'package:ezycourse/presentation/feature/login/viewmodel/login_view_model.dart';

class LoginBinding {
  Future<void> injectDependencies() async {
    locator.registerLazySingleton<LoginViewModel>(
      LoginViewModel(locator.get<LoginRepository>()),
    );
  }
}
