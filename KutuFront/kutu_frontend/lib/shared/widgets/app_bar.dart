import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/core/utils/app_constans.dart';
import 'package:kutu_frontend/features/notifications/UI/bloc/in_app_notification_bloc.dart';
import 'package:kutu_frontend/shared/themes/theme_cubit.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  final double _customHeight = 75.0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return AppBar(
      toolbarHeight: _customHeight,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      backgroundColor: colors.surface,
      automaticallyImplyLeading: false,
      titleSpacing: 16,
      title: Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: BlocBuilder<AccountBloc, AccountState>(
          builder: (context, state) {
            final user = state.user;
            final hasPhoto =
                user?.userPhoto != null && user!.userPhoto!.isNotEmpty;
            final scoreText = user?.overallScore != null
                ? '${user!.overallScore}%'
                : '--%';

            return Row(
              children: [
                GestureDetector(
                  onTap: () => context.pushNamed('account'),
                  child: CircleAvatar(
                    radius: 22.0,
                    backgroundColor: colors.outline,
                    backgroundImage: hasPhoto
                        ? NetworkImage(buildStaticUrl(user.userPhoto))
                        : null,
                    child: !hasPhoto
                        ? Icon(Icons.person, color: colors.surface)
                        : null,
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () => context.pushNamed('history'),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        scoreText,
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: colors.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        S.of(context).skinStatusLabel,
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          color: colors.outline,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(top: 15.0, right: 8.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () {
                  context.read<ThemeCubit>().toggleTheme();
                },
                icon: Icon(
                  isDarkMode
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                  color: colors.onSurface,
                  size: 24,
                ),
                splashRadius: 20,
              ),
              IconButton(
                onPressed: () => context.pushNamed("language"),
                icon: Icon(Icons.language, color: colors.onSurface, size: 24),
                splashRadius: 20,
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    onPressed: () => context.pushNamed("notifications"),
                    icon: Icon(
                      Icons.notifications_outlined,
                      color: colors.onSurface,
                      size: 26,
                    ),
                    splashRadius: 20,
                  ),
                  BlocBuilder<InAppNotificationBloc, NotificationState>(
                    builder: (context, state) {
                      // Логика кружочка работает автоматически на основе стейта
                      if (!state.hasUnread) return const SizedBox.shrink();

                      return Positioned(
                        top: 14,
                        right: 14,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: colors.error,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: colors.surface,
                              width: 1.5,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(_customHeight);
}

class LayerAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;

  const LayerAppBar({super.key, required this.title, this.onBackPressed});

  final double extraHeight = 15.0;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: kToolbarHeight + extraHeight,
      backgroundColor: Theme.of(context).colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      leadingWidth: 40,
      leading: Container(
        margin: const EdgeInsets.only(left: 20),
        alignment: Alignment.center,
        child: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: Theme.of(context).colorScheme.onSurface,
          ),
          onPressed: onBackPressed ?? () => context.pop(),
          style: IconButton.styleFrom(
            padding: EdgeInsets.zero,
            alignment: Alignment.center,
          ),
        ),
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.displayMedium?.copyWith(
          fontWeight: FontWeight.bold,
          fontSize: 20,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + extraHeight);
}
