import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:ezycourse/core/widgets/app_primary_button.dart';
import 'package:ezycourse/core/widgets/app_text_field.dart';
import 'package:flutter/material.dart';

class LoginFormWidget extends StatefulWidget {
  const LoginFormWidget({super.key});

  @override
  State<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<LoginFormWidget> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.primaryColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SignInTitle(),
          const SizedBox(height: 28),
          Theme(
            data: theme.copyWith(
              textTheme: theme.textTheme.copyWith(
                bodyMedium: const TextStyle(
                  color: Color(0xFFB0BEC5),
                  fontSize: 14,
                ),
              ),
              inputDecorationTheme: theme.inputDecorationTheme.copyWith(
                fillColor: const Color(0xFF1E4060),
                labelStyle: const TextStyle(
                  color: Color(0xFFB0BEC5),
                  fontSize: 14,
                ),
                hintStyle: const TextStyle(
                  color: Color(0xFFB0BEC5),
                  fontSize: 14,
                ),
                iconColor: const Color(0xFFB0BEC5),
                suffixIconColor: const Color(0xFFB0BEC5),
                prefixIconColor: const Color(0xFFB0BEC5),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: AppColors.accent,
                    width: 1.5,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            child: Column(
              children: [
                AppTextField(
                  label: 'Email',
                  hint: 'olivia@untitledui.com',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Password',
                  hint: 'Password',
                  controller: _passwordController,
                  obscureText: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _RememberMeRow(
            value: _rememberMe,
            onChanged: (v) => setState(() => _rememberMe = v ?? false),
          ),
          const SizedBox(height: 28),
          AppPrimaryButton(label: 'Login', onPressed: () {}),
        ],
      ),
    );
  }
}

class _SignInTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Sign In',
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _RememberMeRow extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;

  const _RememberMeRow({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 20,
          height: 20,
          child: Checkbox(
            value: value,
            onChanged: onChanged,
            side: const BorderSide(color: Colors.white54),
            fillColor: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.selected)
                  ? AppColors.accent
                  : Colors.transparent,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'Remember me',
          style: TextStyle(color: Colors.white70, fontSize: 14),
        ),
      ],
    );
  }
}
