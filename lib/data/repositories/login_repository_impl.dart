import 'package:ezycourse/data/datasource/remote/api_service/login_api_service/login_api_service.dart';
import 'package:ezycourse/domain/entities/token_entity.dart';
import 'package:ezycourse/domain/repositories/login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginApiService _loginApiService;

  LoginRepositoryImpl(this._loginApiService);

  @override
  Future<bool> login({required String email, required String password}) async {
    final token = await _loginApiService.login(email: email, password: password);

    return true;
  }
}
