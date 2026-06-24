import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/password_reset/UI/bloc/password_reset_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/frosted_glass_card.dart';
import 'package:kutu_frontend/shared/widgets/custom_text_field.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/shared/widgets/navigation_button.dart';

class NewPasswordView extends StatefulWidget {
  const NewPasswordView({super.key});

  @override
  State<NewPasswordView> createState() => _NewPasswordViewState();
}

class _NewPasswordViewState extends State<NewPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void handleSavePassword() {
    if (_formKey.currentState!.validate()) {
      context.read<PasswordResetBloc>().add(
        PasswordResetConfirmRequested(
          newPassword: _passwordController.text,
          confirmPassword: _confirmPasswordController.text,
        ),
      );
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }

  void _showSuccessSnackBar() {
    ScaffoldMessenger.of(context)
        .showSnackBar(
          SnackBar(
            content: Text(S.of(context).passwordChangedSuccess),
            backgroundColor: Theme.of(context).colorScheme.onSurface,
            duration: Duration(seconds: 2),
          ),
        )
        .closed
        .then((_) {
          if (mounted) {
            context.go('/sign-in');
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PasswordResetBloc, PasswordResetState>(
      listener: (context, state) {
        if (state is PasswordResetCompleteSuccess) {
          _showSuccessSnackBar();
        } else if (state is PasswordResetFailure) {
          _showErrorSnackBar(state.message);
        }
      },
      child: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 100, bottom: 20),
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
                          S.of(context).enterNewPasswordTitle,
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        const SizedBox(height: 60),
                        CustomTextField(
                          labelText: S.of(context).newPasswordLabel,
                          obscureText: true,
                          controller: _passwordController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return S.of(context).enterNewPasswordError;
                            }
                            if (value.length < 6) {
                              return S.of(context).passwordMinLengthError;
                            }
                            if (!value.contains(RegExp(r'[A-Z]'))) {
                              return S.of(context).passwordUppercaseError;
                            }
                            if (!value.contains(RegExp(r'[0-9]'))) {
                              return S.of(context).passwordDigitError;
                            }
                            if (!value.contains(
                              RegExp(r'[!@#\$%^&*(),.?":{}|<>]'),
                            )) {
                              return S.of(context).passwordSpecialCharError;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          labelText: S.of(context).confirmPasswordLabel,
                          obscureText: true,
                          controller: _confirmPasswordController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return S.of(context).errorEmptyConfirmPassword;
                            }
                            if (value != _passwordController.text) {
                              return S.of(context).passwordsDoNotMatchError;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 80),
                        BlocBuilder<PasswordResetBloc, PasswordResetState>(
                          builder: (context, state) {
                            final isLoading = state is PasswordResetLoading;
                            return SizedBox(
                              width: double.infinity,
                              child: isLoading
                                  ? const Center(
                                      child: CircularProgressIndicator(),
                                    )
                                  : MainButton(
                                      text: S.of(context).saveButton,
                                      onPressed: handleSavePassword,
                                    ),
                            );
                          },
                        ),
                        const SizedBox(height: 130),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Flexible(
                              child: Text(
                                S.of(context).rememberPassword,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => context.goNamed('sign-in'),
                              child: Text(
                                S.of(context).linkSignIn,
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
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
          ),
          // Кнопка назад зафиксирована и не двигается
          Positioned(
            top: 0,
            left: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(left: 20.0, top: 10.0),
                child: NavigationButton(onPressed: () => context.pop()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
