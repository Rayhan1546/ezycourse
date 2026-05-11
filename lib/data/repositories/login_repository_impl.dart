import 'package:ezycourse/data/datasource/local/secure_storage/secure_token_manager.dart';
import 'package:ezycourse/data/datasource/remote/api_service/login_api_service/login_api_service.dart';
import 'package:ezycourse/domain/repositories/login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginApiService _loginApiService;
  final SecureTokenManager _secureTokenManager;

  LoginRepositoryImpl(this._loginApiService, this._secureTokenManager);

  @override
  Future<bool> login({required String email, required String password}) async {
    final dto = await _loginApiService.login(email: email, password: password);

    await _secureTokenManager.saveValue(dto.toEntity());

    return true;
  }
}
