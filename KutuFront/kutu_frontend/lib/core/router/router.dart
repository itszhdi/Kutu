part of 'config.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  final AuthBloc authBloc;

  AppRouter(this.authBloc);

  late final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    redirect: (context, state) {
      final authState = authBloc.state;
      final location = state.uri.path;

      final isAuthRoute =
          location == '/sign-in' ||
          location == '/sign-up' ||
          location == '/reset-password' ||
          location == '/verify-reset-code' ||
          location == '/new-password';

      final isSplash = location == '/splash';

      if (authState is AuthLoading) {
        return null;
      }

      if (authState is AuthAwaitingVerification) {
        if (location == '/verify-email') {
          return null;
        }
        return '/verify-email';
      }

      if (authState is AuthAuthenticated) {
        if (authState.isNewUser) {
          if (location.startsWith('/analyse-steps') ||
              location.startsWith('/report') ||
              location.startsWith('/recommendations') ||
              location.startsWith('/add-own-product') ||
              location.startsWith('/product-detail')) {
            return null;
          }
          return '/analyse-steps';
        }

        if (isSplash || isAuthRoute || location == '/verify-email') {
          return '/';
        }

        return null;
      }

      if (authState is AuthUnauthenticated || authState is AuthFailure) {
        if (isSplash) {
          return '/sign-in';
        }
        if (isAuthRoute) {
          return null;
        }
        return '/sign-in';
      }

      return null;
    },
    errorBuilder: (context, state) {
      return Scaffold(
        body: Center(
          child: Text(S.of(context).searchError(state.error.toString())),
        ),
      );
    },
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SplashPage(),
      ),

      GoRoute(
        path: '/sign-in',
        name: 'sign-in',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SignInPage(),
      ),
      GoRoute(
        path: '/sign-up',
        name: 'sign-up',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SignUpPage(),
      ),
      GoRoute(
        path: '/reset-password',
        name: 'reset-password',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ResetPasswordPage(),
      ),
      GoRoute(
        path: '/new-password',
        name: 'new-password',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const NewPasswordPage(),
      ),
      GoRoute(
        path: '/verify-reset-code',
        name: 'verify-reset-code',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final args = state.extra as Map<String, dynamic>?;
          final email = args?['email'] as String?;

          if (email == null) {
            return const ResetPasswordPage();
          }

          return VerifyResetCodePage(email: email);
        },
      ),
      GoRoute(
        path: '/verify-email',
        name: 'verify-email',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final args = state.extra as Map<String, dynamic>?;
          int? userId = args?['userId'];
          String? email = args?['email'];

          if (userId == null || email == null) {
            final authState = context.read<AuthBloc>().state;
            if (authState is AuthAwaitingVerification) {
              userId = authState.userId;
              email = authState.email;
            }
          }

          if (userId == null || email == null) {
            return const SignInPage();
          }

          return VerifyEmailPage(userId: userId, email: email);
        },
      ),
      GoRoute(
        path: '/change-info',
        name: 'change-info',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          if (extra == null) return const AccountPage();

          return ChangePersonalInfoPage(
            accountBloc: extra['bloc'] as AccountBloc,
            name: extra['name'] as String?,
            gender: extra['gender'] as String?,
          );
        },
      ),

      GoRoute(
        path: '/change-email',
        name: 'change-email',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          if (extra == null) return const AccountPage();

          return ChangeEmailPage(
            accountBloc: extra['bloc'] as AccountBloc,
            currentEmail: extra['email'] as String?,
          );
        },
        routes: [
          GoRoute(
            path: 'verify',
            name: 'verify-change-email',
            parentNavigatorKey: _rootNavigatorKey,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>?;

              if (extra == null) return const AccountPage();

              return VerifyChangeEmailPage(
                userId: extra['userId'] as int,
                email: extra['email'] as String,
                accountBloc: extra['accountBloc'] as AccountBloc,
              );
            },
          ),
        ],
      ),

      GoRoute(
        path: '/change-password',
        name: 'change-password',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          if (extra == null) return const AccountPage();

          return ChangePasswordPage(accountBloc: extra['bloc'] as AccountBloc);
        },
      ),

      GoRoute(
        path: '/product-detail',
        name: 'product-detail',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          int productId;
          if (state.extra is int) {
            productId = state.extra as int;
          } else if (state.extra is Map<String, dynamic>) {
            final extras = state.extra as Map<String, dynamic>;
            productId = extras['id'] as int;
          } else {
            return Scaffold(
              body: Center(child: Text(S.of(context).productIdMissingError)),
            );
          }
          return ProductDetailPage(productId: productId);
        },
        routes: [
          GoRoute(
            path: 'reviews',
            name: 'product-reviews',
            builder: (context, state) {
              final extras = state.extra as Map<String, dynamic>;

              final cosmeticId = extras['cosmeticId'] as int;
              final reviews = extras['reviews'] as List<ReviewEntity>;
              final bloc = extras['bloc'] as ReviewsBloc;

              return BlocProvider.value(
                value: bloc,
                child: AllReviewsPage(
                  cosmeticId: cosmeticId,
                  initialReviews: reviews,
                ),
              );
            },
          ),
          GoRoute(
            path: 'brand-detail',
            name: 'brand-detail',
            builder: (context, state) {
              final brandId = state.extra as int;

              return BrandDetailPage(brandId: brandId);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/image-viewer',
        name: 'image-viewer',
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) {
          final extras = state.extra as Map<String, dynamic>;
          final images = extras['images'] as List<String>;
          final index = extras['index'] as int;

          return CustomTransitionPage(
            key: state.pageKey,
            child: FullScreenImageViewer(images: images, initialIndex: index),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
            opaque: false,
            barrierColor: Colors.black.withOpacity(0.5),
          );
        },
      ),
      GoRoute(
        path: '/add-review',
        name: 'add-review',
        builder: (context, state) {
          final cosmeticId = state.extra as int;

          return AddReviewPage(cosmeticId: cosmeticId);
        },
      ),
      GoRoute(
        path: '/edit',
        name: 'edit-review',
        builder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          return BlocProvider.value(
            value: args['bloc'] as ReviewsBloc,
            child: EditReviewPage(review: args['review'] as ReviewEntity),
          );
        },
      ),

      GoRoute(
        path: '/analyse-steps',
        name: 'analyse-steps',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SkinAnalysisIntroPage(),
        routes: [
          GoRoute(
            path: 'choose-age',
            name: 'choose-age',
            parentNavigatorKey: _rootNavigatorKey,
            builder: (context, state) => const AgeSelectionPage(),
          ),
          GoRoute(
            path: 'choose-sex',
            name: 'choose-sex',
            parentNavigatorKey: _rootNavigatorKey,
            builder: (context, state) => const ChooseSexPage(),
          ),
          GoRoute(
            path: 'change-skin-data',
            name: 'change-skin-data',
            parentNavigatorKey: _rootNavigatorKey,
            builder: (context, state) => const SkinTypeSelectionPage(),
            routes: [
              GoRoute(
                path: 'your-skin-type',
                name: 'your-skin-type',
                parentNavigatorKey: _rootNavigatorKey,
                builder: (context, state) => const SkinDeterminationArticle(),
              ),
            ],
          ),
          GoRoute(
            path: 'skin-details',
            name: 'skin-details',
            parentNavigatorKey: _rootNavigatorKey,
            builder: (context, state) => const CommentPage(),
          ),
          GoRoute(
            path: 'scan',
            name: 'analyse-scan',
            builder: (context, state) {
              return const AnalyseSkinView();
            },
          ),
        ],
      ),
      GoRoute(
        path: '/report',
        name: 'report',
        builder: (context, state) {
          final analysis = state.extra as SkinAnalysisResult?;
          return SkinAnalysisReportPage(analysisResult: analysis);
        },
      ),
      GoRoute(
        path: '/recommendations',
        name: 'recommendations',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const RecommendationsPage(),
      ),
      GoRoute(
        path: '/add-own-product',
        name: 'add-own-product',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return AddCustomProductPage(
            stepNumber: extra?['stepNumber'] as int?,
            categoryName: extra?['categoryName'] as String?,
          );
        },
      ),
      GoRoute(
        path: '/language',
        name: 'language',
        builder: (context, state) => const LanguagePage(),
      ),
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) => const NotificationsPage(),
      ),
      GoRoute(
        path: '/step-instruction/:categoryName',
        name: 'step-instruction',
        builder: (context, state) {
          final categoryName = state.pathParameters['categoryName']!;
          return StepInstructionPage(categoryName: categoryName);
        },
      ),

      GoRoute(
        path: '/filter',
        name: 'filter',
        builder: (context, state) {
          final params = state.extra as FilterParamsModel?;
          return FilterPage(currentParams: params);
        },
      ),
      GoRoute(
        path: '/account',
        name: 'account',
        builder: (context, state) => const AccountPage(),
      ),
      GoRoute(
        path: '/history',
        name: 'history',
        builder: (context, state) => const HistoryPage(),
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithBottomNavBar(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                name: 'home',
                builder: (context, state) => const HomePage(),
                routes: [
                  GoRoute(
                    path: '/article',
                    name: 'article',
                    builder: (context, state) {
                      final article = state.extra as ArticleEntity;
                      return ArticlePage(article: article);
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/search',
                name: 'search',
                builder: (context, state) => const SearchPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/scan',
                name: 'scan',
                builder: (context, state) => const FaceScanPage(),
                routes: [
                  GoRoute(
                    path: 'choice',
                    name: 'scan-choice',
                    builder: (context, state) => ScanChoicePage(
                      analysisResult: state.extra as SkinAnalysisResult,
                    ),
                  ),
                  GoRoute(
                    path: 'report',
                    name: 'scan-report',
                    builder: (context, state) => SkinAnalysisReportPage(
                      analysisResult: state.extra as SkinAnalysisResult,
                      isFinishMode: true,
                    ),
                  ),
                  GoRoute(
                    path: 'recommendations',
                    name: 'scan-recommendations',
                    builder: (context, state) => const RecommendationsPage(),
                  ),
                  GoRoute(
                    path: 'weekly-done',
                    name: 'scan-weekly-done',
                    builder: (context, state) => const WeeklyScanDonePage(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/my-care',
                name: 'care',
                builder: (context, state) => const DailyRoutinePage(),
                routes: [
                  GoRoute(
                    path: 'likes',
                    name: 'likes',
                    builder: (context, state) => const FavoritesPage(),
                  ),
                  GoRoute(
                    path: 'my-reviews',
                    name: 'my-reviews',
                    builder: (context, state) {
                      return BlocProvider(
                        create: (context) => ReviewsBloc(
                          repository: GetIt.I<ReviewsRepository>(),
                        )..add(LoadMyReviewsEvent()),
                        child: const MyReviewsPage(),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                name: 'settings',
                builder: (context, state) => const StatisticsPage(),
                routes: [
                  GoRoute(
                    path: '/help',
                    name: 'help',
                    builder: (context, state) => const HelpPage(),
                  ),
                  GoRoute(
                    path: '/policy/:lang',
                    name: 'policy',
                    builder: (context, state) {
                      final lang = state.pathParameters['lang'] ?? 'ru';
                      final title =
                          state.uri.queryParameters['title'] ??
                          S.of(context).policyTitle;

                      return PolicyPage(langCode: lang, title: title);
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
