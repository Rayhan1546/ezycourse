import 'package:ezycourse/domain/repositories/auth_repository.dart';
import 'package:ezycourse/presentation/feature/login/viewmodel/login_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginViewModel extends Cubit<LoginState> {
  final AuthRepository _authRepository;

  LoginViewModel(this._authRepository) : super(const LoginInitial());

  void onFormChanged({required String email, required String password}) {
    if (state is LoginLoading) return;

    final canLogin = email.trim().isNotEmpty && password.isNotEmpty;

    if (state.canLogin == canLogin) return;

    emit(LoginInitial(canLogin: canLogin));
  }

  Future<void> login({required String email, required String password}) async {
    emit(LoginLoading(canLogin: state.canLogin));

    try {
      await _authRepository.login(
        email: email.trim(),
        password: password.trim(),
      );
      emit(const LoginSuccess());
    } catch (e) {
      emit(LoginFailure(e.toString(), canLogin: true));
    }
  }
}
