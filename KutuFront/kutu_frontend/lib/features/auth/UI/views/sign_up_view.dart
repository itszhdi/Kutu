import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/auth/UI/bloc/auth_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/frosted_glass_card.dart';
import 'package:kutu_frontend/shared/widgets/custom_text_field.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void handleSignUp() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        RegisterRequested(
          username: _nameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        ),
      );
    }
  }

  bool isValidEmail(String email) {
    return RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    ).hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Center(
        child: SingleChildScrollView(
          child: FrostedGlassCard(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 40.0,
                horizontal: 30.0,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.signUpTitle,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(height: 60),
                    CustomTextField(
                      labelText: s.labelName,
                      controller: _nameController,
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return s.errorEmptyName;
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      labelText: s.labelEmail,
                      controller: _emailController,
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return s.errorEmptyEmail;
                        if (!isValidEmail(value)) return s.errorInvalidEmail;
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      labelText: s.labelPassword,
                      obscureText: true,
                      controller: _passwordController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return s.errorEmptyPassword;
                        }
                        if (value.length < 6) {
                          return s.errorShortPassword;
                        }
                        if (!value.contains(RegExp(r'[A-Z]'))) {
                          return s.errorNoUppercase;
                        }
                        if (!value.contains(RegExp(r'[0-9]'))) {
                          return s.errorNoDigit;
                        }
                        if (!value.contains(
                          RegExp(r'[!@#\$%^&*(),.?":{}|<>]'),
                        )) {
                          return s.errorNoSpecialChar;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      labelText: s.labelConfirmPassword,
                      obscureText: true,
                      controller: _confirmPasswordController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return s.errorEmptyConfirmPassword;
                        }
                        if (value != _passwordController.text) {
                          return s.errorPasswordMismatch;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 80),
                    SizedBox(
                      width: double.infinity,
                      child: MainButton(
                        text: s.btnStart,
                        onPressed: handleSignUp,
                      ),
                    ),
                    const SizedBox(height: 80),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          s.alreadyHaveAccount,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        GestureDetector(
                          onTap: () => context.goNamed('sign-in'),
                          child: Text(
                            s.linkSignIn,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onSurface,
                              decoration: TextDecoration.underline,
                              decorationColor: Theme.of(
                                context,
                              ).colorScheme.onSurface,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
    );
  }
}
