import 'package:ezycourse/di/di_module/injection_container.dart';
import 'package:ezycourse/presentation/navigation/app_navigator.dart';
import 'package:ezycourse/presentation/navigation/routes_config.dart';
import 'package:ezycourse/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await InjectionContainer().injectDependencies();
  AppNavigator.init(routerConfig);
  runApp(const EzyCourseApp());
}

class EzyCourseApp extends StatelessWidget {
  const EzyCourseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'EzyCourse',
      debugShowCheckedModeBanner: false,
      theme: AppTheme(Brightness.light).themeData,
      darkTheme: AppTheme(Brightness.dark).themeData,
      themeMode: ThemeMode.system,
      routerConfig: routerConfig,
    );
  }
}
