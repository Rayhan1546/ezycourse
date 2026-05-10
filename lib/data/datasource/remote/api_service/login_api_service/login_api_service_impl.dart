import 'package:ezycourse/data/datasource/remote/api_client/ezycourse_api_client.dart';
import 'package:ezycourse/data/datasource/remote/api_service/login_api_service/login_api_service.dart';

class LoginApiServiceImpl implements LoginApiService {
  final EzyCourseApiClient _ezyCourseApiClient;

  LoginApiServiceImpl(this._ezyCourseApiClient);

  @override
  Future<void> login({required String email, required String password}) {
    // TODO: implement login
    throw UnimplementedError();
  }
}
