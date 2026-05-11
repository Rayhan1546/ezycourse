import 'package:ezycourse/presentation/feature/login/view/login_screen.dart';
import 'package:ezycourse/presentation/feature/newsfeed/view/newsfeed_screen.dart';
import 'package:go_router/go_router.dart';

import '../feature/splash/view/splash_screen.dart';

part 'routes.dart';

final GoRouter routerConfig = GoRouter(
  initialLocation: _Paths.splash,
  routes: [
    GoRoute(
      path: _Paths.splash,
      name: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: _Paths.login,
      name: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: _Paths.newsFeed,
      name: AppRoutes.newsFeed,
      builder: (context, state) => const NewsfeedScreen(),
    ),
  ],
);
