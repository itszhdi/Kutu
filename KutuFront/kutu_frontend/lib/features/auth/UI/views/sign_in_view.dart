import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/core/errors/error_localized.dart';
import 'package:kutu_frontend/features/auth/UI/bloc/auth_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/frosted_glass_card.dart';
import 'package:kutu_frontend/shared/widgets/custom_text_field.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void handleLogin() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        LoginRequested(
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

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthFailure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(getLocalizedError(context, state.error)),
                backgroundColor: Theme.of(context).colorScheme.onSurface,
              ),
            );
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(0),
            child: FrostedGlassCard(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 55.0,
                  horizontal: 30.0,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.signInTitle,
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      const SizedBox(height: 60),
                      CustomTextField(
                        labelText: s.labelEmail,
                        controller: _emailController,
                        readOnly: isLoading,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return s.errorEmptyEmail;
                          }
                          if (!isValidEmail(value)) return s.errorInvalidEmail;
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        labelText: s.labelPassword,
                        obscureText: true,
                        controller: _passwordController,
                        readOnly: isLoading,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return s.errorEmptyPassword;
                          }
                          return null;
                        },
                        suffix: Padding(
                          padding: const EdgeInsets.only(top: 15.0),
                          child: TextButton(
                            onPressed: () {
                              context.pushNamed('reset-password');
                            },
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              s.forgotPassword,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 80),
                      SizedBox(
                        width: double.infinity,
                        child: isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : MainButton(
                                text: s.btnSignIn,
                                onPressed: handleLogin,
                              ),
                      ),
                      const SizedBox(height: 130),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            s.noAccount,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          GestureDetector(
                            onTap: () => context.goNamed('sign-up'),
                            child: Text(
                              s.linkRegister,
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
      },
    );
  }
}
