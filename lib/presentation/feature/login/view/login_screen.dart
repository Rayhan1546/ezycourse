import 'package:ezycourse/presentation/feature/login/widgets/login_form_widget.dart';
import 'package:ezycourse/presentation/feature/login/widgets/login_logo_widget.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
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
          Column(
            children: [
              Expanded(flex: 5, child: Center(child: LoginLogoWidget())),
              SafeArea(child: Expanded(flex: 4, child: LoginFormWidget())),
            ],
          ),
        ],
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
