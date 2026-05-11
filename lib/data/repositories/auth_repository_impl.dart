import 'package:ezycourse/data/datasource/local/secure_storage/secure_token_manager.dart';
import 'package:ezycourse/data/datasource/remote/api_service/auth_api_service/auth_api_service.dart';
import 'package:ezycourse/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApiService _loginApiService;
  final SecureTokenManager _secureTokenManager;

  AuthRepositoryImpl(this._loginApiService, this._secureTokenManager);

  @override
  Future<bool> login({required String email, required String password}) async {
    final dto = await _loginApiService.login(email: email, password: password);

    await _secureTokenManager.saveValue(dto.toEntity());

    return true;
  }

  @override
  Future<void> logout() async {
    try {
      await _loginApiService.logout();
    } catch (_) {}
    await _secureTokenManager.delete();
  }

  @override
  Future<bool> isLoggedIn() async {
    final token = await _secureTokenManager.getValue();
    return token != null && token.isAuthenticated;
  }
}
