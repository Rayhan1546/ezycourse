import 'package:ezycourse/data/datasource/local/secure_storage/secure_token_manager.dart';
import 'package:ezycourse/di/di_module/di_module.dart';

class ServiceRegisterModule {
  final diModule = DIModule();

  Future<void> registerServices() async {
    diModule.registerLazySingletonFunc<SecureTokenManager>(
      () => SecureTokenManager(),
    );
  }
}
