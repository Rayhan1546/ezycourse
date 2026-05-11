import 'package:ezycourse/data/dtos/login/login_response_dto.dart';

abstract class LoginApiService {
  Future<LoginResponseDto> login({required String email, required String password});
}
