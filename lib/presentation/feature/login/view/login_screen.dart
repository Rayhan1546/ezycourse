import 'package:ezycourse/di/di_module/di_module.dart';
import 'package:ezycourse/presentation/feature/login/binding/login_binding.dart';
import 'package:ezycourse/presentation/feature/login/viewmodel/login_view_model.dart';
import 'package:ezycourse/presentation/feature/login/widgets/login_form_widget.dart';
import 'package:ezycourse/presentation/feature/login/widgets/login_logo_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  void initState() {
    super.initState();
    LoginBinding().injectDependencies();
  }

  @override
  void dispose() {
    locator.disposeViewModel<LoginViewModel>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider.value(
      value: locator.get<LoginViewModel>(),
      child: Scaffold(
        body: Stack(
          children: [
            Stack(
              children: [
                Container(color: theme.primaryColor.withAlpha(220)),
                Positioned(
                  top: -60,
                  right: -40,
                  child: _Circle(size: 220, opacity: 0.06),
                ),
                Positioned(
                  top: 100,
                  left: -70,
                  child: _Circle(size: 200, opacity: 0.05),
                ),
                Positioned(
                  top: 60,
                  right: 60,
                  child: _Circle(size: 120, opacity: 0.04),
                ),
              ],
            ),
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Expanded(flex: 2, child: Center(child: LoginLogoWidget())),
                  Expanded(flex: 3, child: LoginFormWidget()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Circle extends StatelessWidget {
  final double size;
  final double opacity;

  const _Circle({required this.size, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(opacity),
      ),
    );
  }
}
