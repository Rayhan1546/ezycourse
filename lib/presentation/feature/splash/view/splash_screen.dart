import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:ezycourse/di/di_module/di_module.dart';
import 'package:ezycourse/presentation/feature/splash/binding/splash_binding.dart';
import 'package:ezycourse/presentation/feature/splash/viewmodel/splash_states.dart';
import 'package:ezycourse/presentation/feature/splash/viewmodel/splash_view_model.dart';
import 'package:ezycourse/presentation/navigation/app_navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    SplashBinding().injectDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      locator.get<SplashViewModel>().checkAuth();
    });
  }

  @override
  void dispose() {
    locator.disposeViewModel<SplashViewModel>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider.value(
      value: locator.get<SplashViewModel>(),
      child: BlocListener<SplashViewModel, SplashState>(
        listener: (context, state) {
          if (state is SplashNavigateToFeed) {
            AppNavigator().navigateToNewsfeed();
          } else if (state is SplashNavigateToLogin) {
            AppNavigator().navigateToLogin();
          }
        },

        child: Scaffold(
          backgroundColor: theme.primaryColor,
          body: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'EZ',
                    style: TextStyle(
                      color: AppColors.primaryDark,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                const Text(
                  'ezycourse',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
