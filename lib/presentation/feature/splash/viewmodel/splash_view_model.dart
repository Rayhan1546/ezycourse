import 'package:ezycourse/domain/repositories/auth_repository.dart';
import 'package:ezycourse/presentation/feature/splash/viewmodel/splash_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashViewModel extends Cubit<SplashState> {
  final AuthRepository _authRepository;

  SplashViewModel(this._authRepository) : super(SplashInitial());

  Future<void> checkAuth() async {
    final results = await Future.wait([
      _authRepository.isLoggedIn(),
      Future.delayed(const Duration(seconds: 2)),
    ]);

    final isLoggedIn = results.first as bool;
    emit(isLoggedIn ? SplashNavigateToFeed() : SplashNavigateToLogin());
  }
}
