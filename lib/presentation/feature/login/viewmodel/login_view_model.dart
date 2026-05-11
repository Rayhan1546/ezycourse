import 'package:ezycourse/domain/repositories/login_repository.dart';
import 'package:ezycourse/presentation/feature/login/viewmodel/login_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginViewModel extends Cubit<LoginState> {
  final LoginRepository _loginRepository;

  LoginViewModel(this._loginRepository) : super(LoginInitial());

  Future<void> login({required String email, required String password}) async {
    emit(LoginLoading());
    try {
      await _loginRepository.login(
        email: email.trim(),
        password: password.trim(),
      );
      emit(LoginSuccess());
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}
