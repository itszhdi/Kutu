import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/password_reset/UI/bloc/password_reset_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/frosted_glass_card.dart';
import 'package:kutu_frontend/shared/widgets/custom_text_field.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/shared/widgets/navigation_button.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void handleResetPass() {
    if (_formKey.currentState!.validate()) {
      context.read<PasswordResetBloc>().add(
        PasswordResetRequested(email: _emailController.text.trim()),
      );
    }
  }

  bool isValidEmail(String email) {
    return RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    ).hasMatch(email);
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }

  @override
  @override
  Widget build(BuildContext context) {
    return BlocListener<PasswordResetBloc, PasswordResetState>(
      listener: (context, state) {
        if (state is PasswordResetEmailSentSuccess) {
          context.pushNamed('verify-reset-code', extra: {'email': state.email});
        } else if (state is PasswordResetFailure) {
          _showErrorSnackBar(state.message);
        }
      },
      child: Stack(
        children: [
          Positioned.fill(
            child: Center(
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
                            S.of(context).forgotPasswordTitle,
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          const SizedBox(height: 60),
                          CustomTextField(
                            labelText: 'E-mail',
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return S.of(context).errorEmptyEmail;
                              }
                              if (!isValidEmail(value)) {
                                return S.of(context).errorInvalidEmail;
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
                                        text: S.of(context).resetButton,
                                        onPressed: handleResetPass,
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
                                  S.of(context).sendCodeToEmailHint,
                                  style: Theme.of(context).textTheme.bodySmall,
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
          ),
          // Кнопка остается на месте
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
