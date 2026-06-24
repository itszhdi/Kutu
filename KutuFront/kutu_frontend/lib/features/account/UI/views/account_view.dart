import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/core/utils/app_constans.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/features/account/UI/widgets/delete_dialog.dart';
import 'package:kutu_frontend/features/auth/UI/bloc/auth_bloc.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: LayerAppBar(title: s.accountTitle),
      body: BlocListener<AccountBloc, AccountState>(
        listenWhen: (previous, current) {
          return current.lastAction == AccountAction.delete ||
              current.lastAction == AccountAction.fetch;
        },
        listener: (context, state) {
          if (state.status == AccountStatus.failure &&
              state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          }
          if (state.status == AccountStatus.actionSuccess &&
              state.lastAction == AccountAction.delete) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.actionMessage ?? s.accountDeletedDefault),
              ),
            );

            context.read<AuthBloc>().add(LogoutRequested());
          }
        },
        child: BlocBuilder<AccountBloc, AccountState>(
          builder: (context, state) {
            if (state.status == AccountStatus.loading && state.user == null) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.user == null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(s.loadDataFailed),
                    TextButton(
                      onPressed: () {
                        context.read<AccountBloc>().add(AccountDataFetched());
                      },
                      child: Text(s.retryButton),
                    ),
                  ],
                ),
              );
            }

            final user = state.user!;
            final accountBloc = context.read<AccountBloc>();

            return SingleChildScrollView(
              padding: const EdgeInsets.all(22.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      decoration: const BoxDecoration(shape: BoxShape.circle),
                      child: Builder(
                        builder: (context) {
                          final photo = user.userPhoto;

                          final hasPhoto =
                              photo != null &&
                              photo.trim().isNotEmpty &&
                              photo != 'null';

                          return CircleAvatar(
                            radius: 45.0,
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.outline,
                            backgroundImage: hasPhoto
                                ? NetworkImage(buildStaticUrl(photo))
                                : null,
                            child: !hasPhoto
                                ? Icon(
                                    Icons.person,
                                    size: 45,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.surface,
                                  )
                                : null,
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  _buildSectionHeader(
                    context,
                    s.personalDataSection,
                    onEdit: () {
                      context.pushNamed(
                        'change-info',
                        extra: {
                          'bloc': accountBloc,
                          'name': user.username,
                          'age': user.age?.toString(),
                          'gender': user.sex,
                        },
                      );
                    },
                  ),
                  _buildInfoTile(context, s.nameInfo(user.username)),
                  _buildInfoTile(
                    context,
                    s.ageInfo(user.age?.toString() ?? s.notSpecified),
                  ),
                  _buildInfoTile(
                    context,
                    s.sexInfo(user.sex ?? s.notSpecified),
                  ),

                  const SizedBox(height: 32),

                  _buildSectionHeader(context, s.emailSection),
                  _buildEditableInfoTile(
                    context,
                    user.email,
                    onEdit: () {
                      context.pushNamed(
                        'change-email',
                        extra: {'bloc': accountBloc, 'email': user.email},
                      );
                    },
                  ),

                  const SizedBox(height: 32),

                  _buildSectionHeader(context, s.passwordSection),
                  _buildEditableInfoTile(
                    context,
                    '************',
                    onEdit: () {
                      context.pushNamed(
                        'change-password',
                        extra: {'bloc': accountBloc},
                      );
                    },
                  ),

                  const SizedBox(height: 48),

                  MainButton(
                    text: s.logoutButton,
                    onPressed: () {
                      context.read<AuthBloc>().add(LogoutRequested());
                    },
                    backgroundColor: Theme.of(context).colorScheme.onSurface,
                  ),
                  const SizedBox(height: 15),

                  MainButton(
                    text: s.deleteAccountButton,
                    onPressed: () {
                      final accountBloc = context.read<AccountBloc>();

                      showDialog(
                        context: context,
                        builder: (context) => DeleteAccountDialog(
                          onConfirm: () {
                            accountBloc.add(AccountDeleted());
                          },
                        ),
                      );
                    },
                    backgroundColor: Theme.of(context).colorScheme.error,
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title, {
    VoidCallback? onEdit,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          if (onEdit != null)
            IconButton(
              icon: Icon(
                Icons.edit_outlined,
                color: Theme.of(context).colorScheme.onSurface,
                size: 20,
              ),
              onPressed: onEdit,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              splashRadius: 20,
            ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(BuildContext context, String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.onSurface,
            width: 0.5,
          ),
        ),
      ),
      child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
    );
  }

  Widget _buildEditableInfoTile(
    BuildContext context,
    String text, {
    required VoidCallback onEdit,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.onSurface,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text, style: Theme.of(context).textTheme.bodyMedium),
          IconButton(
            icon: Icon(
              Icons.edit_outlined,
              color: Theme.of(context).colorScheme.onSurface,
              size: 20,
            ),
            onPressed: onEdit,
            splashRadius: 20,
          ),
        ],
      ),
    );
  }
}
