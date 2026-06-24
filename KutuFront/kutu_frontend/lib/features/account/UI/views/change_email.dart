import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/shared/widgets/custom_text_field.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/shared/widgets/frosted_glass_card.dart';
import 'package:kutu_frontend/shared/widgets/navigation_button.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class ChangeEmailView extends StatefulWidget {
  final String? currentEmail;

  const ChangeEmailView({super.key, this.currentEmail});

  @override
  State<ChangeEmailView> createState() => _ChangeEmailViewState();
}

class _ChangeEmailViewState extends State<ChangeEmailView> {
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.currentEmail ?? '');
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onSave() {
    if (_emailController.text.isNotEmpty) {
      context.read<AccountBloc>().add(
        AccountEmailUpdated(_emailController.text.trim()),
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
            return current.lastAction == AccountAction.updateEmail;
          },
          listener: (context, state) {
            if (state.status == AccountStatus.success) {
              if (state.user != null) {
                context.pushNamed(
                  'verify-change-email',
                  extra: {
                    'userId': state.user!.userId,
                    'email': state.user!.email,
                    'accountBloc': context.read<AccountBloc>(),
                  },
                );
              }
            }
            if (state.status == AccountStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    state.errorMessage ?? s.changeEmailErrorDefault,
                  ),
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
              );
            }
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 180, bottom: 20),
            child: FrostedGlassCard(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 55.0,
                  horizontal: 30.0,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.changeEmailTitle,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(height: 60),
                    CustomTextField(
                      labelText: s.emailFieldLabel,
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 100),
                    BlocBuilder<AccountBloc, AccountState>(
                      builder: (context, state) {
                        final isLoading =
                            state.status == AccountStatus.loading &&
                            state.lastAction == AccountAction.updateEmail;
                        return SizedBox(
                          width: double.infinity,
                          child: isLoading
                              ? const Center(child: CircularProgressIndicator())
                              : MainButton(
                                  text: s.saveButton,
                                  onPressed: _onSave,
                                ),
                        );
                      },
                    ),
                    const SizedBox(height: 50),
                    Text(
                      s.changeEmailInfoText,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                        height: 1.4,
                      ),
                    ),
                  ],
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
