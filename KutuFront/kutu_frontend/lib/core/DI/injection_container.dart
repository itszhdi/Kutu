import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/core/services/notification_service.dart';
import 'package:kutu_frontend/features/account/UI/bloc/likes/favorites_bloc.dart';
import 'package:kutu_frontend/features/account/data/datasources/favorites_remote_datasource.dart';
import 'package:kutu_frontend/features/account/data/repositories/favorites_repository_impl.dart';
import 'package:kutu_frontend/features/account/domain/repositories/favorites_repository.dart';
import 'package:kutu_frontend/features/account/domain/usecases/get_user_likes_usecase.dart';
import 'package:kutu_frontend/features/account/domain/usecases/toggle_like_usecase.dart';
import 'package:kutu_frontend/features/analyse/UI/bloc/analyse_bloc.dart';
import 'package:kutu_frontend/features/analyse/data/datasources/analyse_remote_datasource.dart';
import 'package:kutu_frontend/features/analyse/data/repositories/analyse_repository_impl.dart';
import 'package:kutu_frontend/features/analyse/domain/repositories/analyse_repository.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/get_analyse_history.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/get_skin_types.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/save_age.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/save_sex.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/save_skin_details.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/save_skin_type.dart';
import 'package:kutu_frontend/features/analyse/domain/usecases/submit_skin_rating.dart';
import 'package:kutu_frontend/features/notifications/UI/bloc/in_app_notification_bloc.dart';
import 'package:kutu_frontend/features/notifications/data/repositories/in_app_notification_repository.dart';
import 'package:kutu_frontend/features/product/UI/bloc/product_bloc.dart';
import 'package:kutu_frontend/features/product/UI/bloc/shop_bloc.dart';
import 'package:kutu_frontend/features/product/data/datasources/cosmetic_remote_data_source.dart';
import 'package:kutu_frontend/features/product/data/repositories/cosmetic_repository_impl.dart';
import 'package:kutu_frontend/features/product/domain/repositories/cosmetic_repository.dart';
import 'package:kutu_frontend/features/recommendations/UI/bloc/recommendation_bloc.dart';
import 'package:kutu_frontend/features/recommendations/data/datasources/recommendation_remote_data_source.dart';
import 'package:kutu_frontend/features/recommendations/data/repositories/recommendation_repository_impl.dart';
import 'package:kutu_frontend/features/recommendations/domain/repositories/recommendation_repository.dart';
import 'package:kutu_frontend/features/schedule/UI/bloc/care/care_bloc.dart';
import 'package:kutu_frontend/features/schedule/UI/bloc/daily_routine/daily_routine_bloc.dart';
import 'package:kutu_frontend/features/schedule/data/datasources/care_remote_data_source.dart';
import 'package:kutu_frontend/features/schedule/data/repositories/care_repository_impl.dart';
import 'package:kutu_frontend/features/schedule/domain/repositories/care_repository.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/add_care_item.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/add_user_cosmetic_to_care.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/delete_care_item.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/get_daily_tips_usecase.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/get_logs_by_date.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/get_my_care.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/save_care.dart';
import 'package:kutu_frontend/features/schedule/domain/usecases/toggle_routine_log.dart';
import 'package:kutu_frontend/features/settings/UI/bloc/policy/policy_bloc.dart';
import 'package:kutu_frontend/features/settings/UI/bloc/statistics/statistic_bloc.dart';
import 'package:kutu_frontend/features/settings/data/datasources/help_remote_data_source.dart';
import 'package:kutu_frontend/features/settings/data/datasources/policy_remote_data_source.dart';
import 'package:kutu_frontend/features/settings/data/datasources/statistics_remote_datasource.dart';
import 'package:kutu_frontend/features/settings/data/repositories/policy_repository_impl.dart';
import 'package:kutu_frontend/features/settings/data/repositories/statistics_repository_impl.dart';
import 'package:kutu_frontend/features/settings/data/usecases/get_statistics_usecase.dart';
import 'package:kutu_frontend/features/settings/domain/repositories/policy_repository.dart';
import 'package:kutu_frontend/features/settings/domain/repositories/statistics_repository.dart';
import 'package:kutu_frontend/shared/locale/locale_cubit.dart';
import 'package:kutu_frontend/shared/themes/theme_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Core
import 'package:kutu_frontend/core/network/api_client.dart';
import 'package:kutu_frontend/core/router/config.dart';
import 'package:kutu_frontend/core/storage/token_storage.dart';

// User Cosmetic Feature
import 'package:kutu_frontend/features/user_cosmetic/UI/bloc/user_cosmetic_bloc.dart';
import 'package:kutu_frontend/features/user_cosmetic/data/datasources/user_cosmetic_remote_datasource.dart';
import 'package:kutu_frontend/features/user_cosmetic/data/repositories/user_cosmetic_repository_impl.dart';
import 'package:kutu_frontend/features/user_cosmetic/domain/repositories/user_cosmetic_repository.dart';
import 'package:kutu_frontend/features/user_cosmetic/domain/usecases/create_user_cosmetic_usecase.dart';

// Auth Feature
import 'package:kutu_frontend/features/auth/UI/bloc/auth_bloc.dart';
import 'package:kutu_frontend/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:kutu_frontend/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:kutu_frontend/features/auth/domain/repositories/auth_repository.dart';

// Search Feature
import 'package:kutu_frontend/features/search/UI/bloc/filter/filter_bloc.dart';
import 'package:kutu_frontend/features/search/UI/bloc/search/search_bloc.dart';
import 'package:kutu_frontend/features/search/data/datasources/search_remote_datasource.dart';
import 'package:kutu_frontend/features/search/data/repositories/search_repository_impl.dart';
import 'package:kutu_frontend/features/search/domain/repositories/search_repository.dart';

// Account Feature
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/features/account/data/datasources/account_remote_datasource.dart';
import 'package:kutu_frontend/features/account/data/repositories/account_repository_impl.dart';
import 'package:kutu_frontend/features/account/domain/repositories/account_repository.dart';

// Password Reset Feature
import 'package:kutu_frontend/features/password_reset/UI/bloc/password_reset_bloc.dart';
import 'package:kutu_frontend/features/password_reset/data/repositories/password_reset_repository.dart';
import 'package:kutu_frontend/features/password_reset/domain/repositories/password_reset_repository.dart';

// --- Home (Articles) Feature ---
import 'package:kutu_frontend/features/home/data/datasources/article_remote_data_source.dart';
import 'package:kutu_frontend/features/home/data/repositories/article_repository_impl.dart';
import 'package:kutu_frontend/features/home/domain/repositories/article_repository.dart';
import 'package:kutu_frontend/features/home/UI/bloc/articles_bloc/articles_bloc.dart';

// --- Reviews Feature ---
import 'package:kutu_frontend/features/review/data/datasources/reviews_remote_datasource.dart';
import 'package:kutu_frontend/features/review/data/repositories/reviews_repository_impl.dart';
import 'package:kutu_frontend/features/review/domain/repositories/reviews_repository.dart';
import 'package:kutu_frontend/features/review/UI/bloc/review_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  // Core
  sl.registerLazySingleton(() => TokenStorage(sl()));
  sl.registerLazySingleton(() => ApiClient(sl(), sl()));

  // Notifications
  final notificationService = NotificationService();
  notificationService.init();
  sl.registerLazySingleton(() => notificationService);

  // ---------------------------------------------------------------------------
  // DATA SOURCES
  // ---------------------------------------------------------------------------
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<SearchRemoteDataSource>(
    () => SearchRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<AccountRemoteDataSource>(
    () => AccountRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<ArticleRemoteDataSource>(
    () => ArticleRemoteDataSource(dio: sl<ApiClient>().dio),
  );
  sl.registerLazySingleton<ReviewsRemoteDataSource>(
    () => ReviewsRemoteDataSource(sl<ApiClient>()),
  );
  sl.registerLazySingleton<IPolicyRemoteDataSource>(
    () => PolicyRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<FavoritesRemoteDataSource>(
    () => FavoritesRemoteDataSourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton<CosmeticRemoteDataSource>(
    () => CosmeticRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<AnalyseRemoteDataSource>(
    () => AnalyseRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<RecommendationRemoteDataSource>(
    () => RecommendationRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<ICareRemoteDataSource>(
    () => CareRemoteDataSourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton<StatisticsRemoteDataSource>(
    () => StatisticsRemoteDataSourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton(() => HelpRemoteDataSource(sl()));
  sl.registerLazySingleton<UserCosmeticRemoteDataSource>(
    () => UserCosmeticRemoteDataSourceImpl(sl()),
  );

  // ---------------------------------------------------------------------------
  // REPOSITORIES
  // ---------------------------------------------------------------------------
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl(), tokenStorage: sl()),
  );
  sl.registerLazySingleton<SearchRepository>(() => SearchRepositoryImpl(sl()));
  sl.registerLazySingleton<PasswordResetRepository>(
    () => PasswordResetRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<AccountRepository>(
    () => AccountRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<ArticleRepository>(
    () => ArticleRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<ReviewsRepository>(
    () => ReviewsRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<IPolicyRepository>(() => PolicyRepositoryImpl(sl()));
  sl.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<AnalyseRepository>(
    () => AnalyseRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<CosmeticRepository>(
    () => CosmeticRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<RecommendationRepository>(
    () => RecommendationRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<CareRepository>(
    () => CareRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => InAppNotificationRepository(sl()));
  sl.registerLazySingleton<StatisticsRepository>(
    () => StatisticsRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<UserCosmeticRepository>(
    () => UserCosmeticRepositoryImpl(sl()),
  );

  // ---------------------------------------------------------------------------
  // BLoC
  // ---------------------------------------------------------------------------
  sl.registerLazySingleton(() => AuthBloc(sl()));
  sl.registerFactory(() => SearchBloc(searchRepository: sl()));
  sl.registerFactory<PasswordResetBloc>(() => PasswordResetBloc(sl()));
  sl.registerFactory(() => AccountBloc(sl()));
  sl.registerFactory(() => FilterBloc(searchRepository: sl()));
  sl.registerFactory(() => ArticlesBloc(repository: sl<ArticleRepository>()));
  sl.registerFactory(() => ReviewsBloc(repository: sl()));
  sl.registerFactory(() => PolicyBloc(sl()));
  sl.registerFactory(() => FavoritesBloc(getUserLikes: sl(), toggleLike: sl()));
  sl.registerFactory(
    () => AnalyseBloc(
      saveBirthDateUseCase: sl(),
      saveSexUseCase: sl(),
      saveSkinTypeUseCase: sl(),
      saveSkinDetailsUseCase: sl(),
      getSkinTypesUseCase: sl(),
      getAnalyseHistoryUseCase: sl(),
      submitSkinRatingUseCase: sl(),
    ),
  );
  sl.registerFactory(() => ProductBloc(sl()));
  sl.registerFactory(
    () => RecommendationBloc(repository: sl(), careRepository: sl()),
  );
  sl.registerLazySingleton(
    () => CareBloc(
      getMyCare: sl(),
      saveCareRoutine: sl(),
      deleteCareItem: sl(),
      getDailyTips: sl(),
      addCareItem: sl(),
      addUserCosmeticToCare: sl(),
    ),
  );
  sl.registerFactory(
    () => DailyRoutineBloc(
      getMyCare: sl(),
      getLogsByDate: sl(),
      toggleRoutineLog: sl(),
      notificationService: sl(),
      inAppNotificationBloc: sl(),
    ),
  );
  sl.registerFactory(() => ShopBloc(sl()));
  sl.registerLazySingleton(
    () => InAppNotificationBloc(sl())..add(LoadNotifications()),
  );
  sl.registerFactory(() => StatisticsBloc(getStatistics: sl()));
  sl.registerFactory(
    () => UserCosmeticBloc(createUseCase: sl(), searchRepository: sl()),
  );

  // ---------------------------------------------------------------------------
  // Use Cases
  // ---------------------------------------------------------------------------

  sl.registerLazySingleton(() => GetUserLikesUseCase(sl()));
  sl.registerLazySingleton(() => ToggleLikeUseCase(sl()));
  sl.registerLazySingleton(() => SaveBirthDateUseCase(sl()));
  sl.registerLazySingleton(() => SaveSexUseCase(sl()));
  sl.registerLazySingleton(() => SaveSkinTypeUseCase(sl()));
  sl.registerLazySingleton(() => SaveSkinDetailsUseCase(sl()));
  sl.registerLazySingleton(() => GetSkinTypesUseCase(sl()));
  sl.registerLazySingleton(() => GetMyCareUseCase(sl()));
  sl.registerLazySingleton(() => SaveCareRoutineUseCase(sl()));
  sl.registerLazySingleton(() => DeleteCareItemUseCase(sl()));
  sl.registerLazySingleton(() => GetLogsByDateUseCase(sl()));
  sl.registerLazySingleton(() => ToggleRoutineLogUseCase(sl()));
  sl.registerLazySingleton(() => GetDailyTipsUseCase(sl()));
  sl.registerLazySingleton(() => GetStatisticsUseCase(sl()));
  sl.registerLazySingleton(() => GetAnalyseHistoryUseCase(sl()));
  sl.registerLazySingleton(() => AddCareItemUseCase(sl()));
  sl.registerLazySingleton(() => SubmitSkinRatingUseCase(sl()));
  sl.registerLazySingleton(() => CreateUserCosmeticUseCase(sl()));
  sl.registerLazySingleton(() => AddUserCosmeticToCareUseCase(sl()));

  // ---------------------------------------------------------------------------
  // App Cubits
  // ---------------------------------------------------------------------------
  sl.registerFactory(() => LocaleCubit(sl()));
  sl.registerFactory(() => ThemeCubit(sl()));

  // ---------------------------------------------------------------------------
  // Router
  // ---------------------------------------------------------------------------
  sl.registerLazySingleton<GoRouter>(() => AppRouter(sl()).router);
}
