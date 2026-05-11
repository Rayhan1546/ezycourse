import 'package:ezycourse/presentation/navigation/routes_config.dart';
import 'package:go_router/go_router.dart';

class AppNavigator {
  static AppNavigator? _instance;

  late final GoRouter _router;

  AppNavigator._(this._router);

  factory AppNavigator() {
    if (_instance == null) {
      throw Exception(
        'AppNavigator is not initialized. Call AppNavigator.init() first.',
      );
    }
    return _instance!;
  }

  static void init(GoRouter router) {
    _instance ??= AppNavigator._(router);
  }

  void navigateToLogin() => _router.goNamed(AppRoutes.login);

  void navigateToNewsfeed() => _router.goNamed(AppRoutes.newsFeed);

  Future<void> navigateToCreatePost() => _router.pushNamed(AppRoutes.createPost);

  void back() => _router.pop();

  bool canGoBack() => _router.canPop();
}
