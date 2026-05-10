import 'package:ezycourse/presentation/feature/login/view/login_screen.dart';
import 'package:go_router/go_router.dart';

part 'routes.dart';

final GoRouter routerConfig = GoRouter(
  initialLocation: _Paths.login,
  routes: [
    GoRoute(
      path: _Paths.login,
      name: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
    ),
  ],
);
