import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/shared/widgets/frosted_glass_card.dart';
import 'package:kutu_frontend/shared/widgets/custom_text_field.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/shared/widgets/navigation_button.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final _formKey = GlobalKey<FormState>();

  // Контроллеры
  late final TextEditingController _currentPasswordController;
  late final TextEditingController _newPasswordController;
  late final TextEditingController _confirmPasswordController;

  @override
  void initState() {
    super.initState();
    _currentPasswordController = TextEditingController();
    _newPasswordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSave() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AccountBloc>().add(
        AccountPasswordUpdated(
          oldPassword: _currentPasswordController.text,
          newPassword: _newPasswordController.text,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Stack(
      children: [
        BlocListener<AccountBloc, AccountState>(
          listenWhen: (previous, current) {
            return current.lastAction == AccountAction.changePassword;
          },
          listener: (context, state) {
            if (state.status == AccountStatus.actionSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.actionMessage ?? s.passwordChangeSuccess),
                  backgroundColor: Theme.of(context).colorScheme.onSurface,
                ),
              );
              context.pop();
            }
            if (state.status == AccountStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage ?? s.passwordChangeError),
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
              );
            }
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 150, bottom: 20),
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
                        s.changePasswordTitle,
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      const SizedBox(height: 60),

                      CustomTextField(
                        labelText: s.currentPasswordLabel,
                        obscureText: true,
                        controller: _currentPasswordController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return s.enterCurrentPasswordError;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      CustomTextField(
                        labelText: s.newPasswordLabel,
                        obscureText: true,
                        controller: _newPasswordController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return s.enterNewPasswordError;
                          }
                          if (value.length < 6) {
                            return s.passwordMinLengthError;
                          }
                          if (!value.contains(RegExp(r'[A-Z]'))) {
                            return s.passwordUppercaseError;
                          }
                          if (!value.contains(RegExp(r'[0-9]'))) {
                            return s.passwordDigitError;
                          }
                          if (!value.contains(
                            RegExp(r'[!@#\$%^&*(),.?":{}|<>]'),
                          )) {
                            return s.passwordSpecialCharError;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      CustomTextField(
                        labelText: s.confirmPasswordLabel,
                        obscureText: true,
                        controller: _confirmPasswordController,
                        validator: (value) {
                          if (value != _newPasswordController.text) {
                            return s.passwordsDoNotMatchError;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 100),

                      BlocBuilder<AccountBloc, AccountState>(
                        builder: (context, state) {
                          final isLoading =
                              state.status == AccountStatus.loading &&
                              state.lastAction == AccountAction.changePassword;
                          return SizedBox(
                            width: double.infinity,
                            child: isLoading
                                ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : MainButton(
                                    text: s.saveButton,
                                    onPressed: _onSave,
                                  ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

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
    );
  }
}
