sealed class LoginState {
  final bool canLogin;
  const LoginState({this.canLogin = false});
}

class LoginInitial extends LoginState {
  const LoginInitial({super.canLogin});
}

class LoginLoading extends LoginState {
  const LoginLoading({super.canLogin});
}

class LoginSuccess extends LoginState {
  const LoginSuccess() : super(canLogin: true);
}

class LoginFailure extends LoginState {
  final String message;
  const LoginFailure(this.message, {super.canLogin}) ;
}
