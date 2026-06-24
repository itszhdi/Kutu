import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/features/notifications/UI/bloc/in_app_notification_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart' as di;
import 'package:kutu_frontend/features/auth/UI/bloc/auth_bloc.dart';
import 'package:kutu_frontend/features/account/UI/bloc/likes/favorites_bloc.dart';
import 'package:kutu_frontend/shared/locale/locale_cubit.dart';
import 'package:kutu_frontend/shared/themes/app_theme.dart';
import 'package:kutu_frontend/features/schedule/UI/bloc/daily_routine/daily_routine_bloc.dart';
import 'package:kutu_frontend/core/services/notification_service.dart';
import 'package:kutu_frontend/shared/themes/theme_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    initializeDateFormatting('ru', null),
    initializeDateFormatting('kk', null),
    initializeDateFormatting('en', null),
  ]);
  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: di.sl<AuthBloc>()..add(CheckAuthStatusRequested()),
        ),
        // Кубиты чисто на приложение
        BlocProvider(create: (_) => di.sl<ThemeCubit>()),
        BlocProvider(create: (_) => di.sl<LocaleCubit>()),
        // Общие блоки, которые нужны в разных местах приложения
        BlocProvider.value(value: di.sl<InAppNotificationBloc>()),
        BlocProvider(create: (_) => di.sl<AccountBloc>()),
        BlocProvider(create: (_) => di.sl<FavoritesBloc>()),
        BlocProvider<DailyRoutineBloc>(
          create: (_) => di.sl<DailyRoutineBloc>(),
        ),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<LocaleCubit, Locale>(
            listener: (context, _) {
              context.read<DailyRoutineBloc>().add(ClearRoutineCache());
              context.read<DailyRoutineBloc>().add(LoadRoutine(DateTime.now()));

              final authState = context.read<AuthBloc>().state;
              if (authState is AuthAuthenticated) {
                context
                    .read<FavoritesBloc>()
                    .add(LoadFavoritesEvent(authState.user.userId));
              }
            },
          ),
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthAuthenticated) {
                final userId = state.user.userId;

                context.read<AccountBloc>().add(AccountDataFetched());
                context.read<FavoritesBloc>().add(LoadFavoritesEvent(userId));
                context.read<DailyRoutineBloc>().add(LoadRoutine(DateTime.now()));
                di.sl<NotificationService>().scheduleWeeklyScanReminder(
                  title: S.current.notifWeeklyScanTitle,
                  body: S.current.notifWeeklyScanBody,
                );
                di.sl<NotificationService>().checkAndScheduleQuarterlyCareSuggestion(
                  title: S.current.notifQuarterlyTitle,
                  body: S.current.notifQuarterlyBody,
                );
              } else if (state is AuthUnauthenticated) {
                context.read<DailyRoutineBloc>().add(ClearRoutineCache());
              }
            },
          ),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return BlocBuilder<LocaleCubit, Locale>(
              builder: (context, locale) {
                return TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  key: ValueKey(themeMode),
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.scale(
                        scale: 0.97 + (0.03 * value),
                        child: child,
                      ),
                    );
                  },
                  child: MaterialApp.router(
                    routerConfig: di.sl<GoRouter>(),
                    debugShowCheckedModeBanner: false,

                    title: 'Kutu',
                    theme: AppTheme.lightThemeMode,
                    darkTheme: AppTheme.darkThemeMode,
                    themeMode: themeMode,

                    locale: locale,
                    localizationsDelegates: const [
                      S.delegate,
                      GlobalMaterialLocalizations.delegate,
                      GlobalWidgetsLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                    ],
                    supportedLocales: S.delegate.supportedLocales,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
