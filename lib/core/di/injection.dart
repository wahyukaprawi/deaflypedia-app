import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:deaflypedia_v2/core/network/network_cubit.dart';
import 'package:deaflypedia_v2/core/network/network_info.dart';
import 'package:deaflypedia_v2/core/services/app_info.dart';
import 'package:deaflypedia_v2/core/storage/prefs_service.dart';
import 'package:deaflypedia_v2/features/alphabet/data/data_sources/alphabet_remote_data_source.dart';
import 'package:deaflypedia_v2/features/alphabet/data/repository/alphabet_repository_impl.dart';
import 'package:deaflypedia_v2/features/alphabet/domain/repository/alphabet_repository.dart';
import 'package:deaflypedia_v2/features/alphabet/domain/usecases/get_alphabet_sign_usecase.dart';
import 'package:deaflypedia_v2/features/alphabet/presentation/bloc/alphabet_detail_cubit.dart';
import 'package:deaflypedia_v2/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:deaflypedia_v2/features/auth/data/data_sources/avatar_remote_data_source.dart';
import 'package:deaflypedia_v2/features/auth/data/data_sources/user_remote_data_source.dart';
import 'package:deaflypedia_v2/features/auth/data/repository/auth_repository_impl.dart';
import 'package:deaflypedia_v2/features/auth/domain/repository/auth_repository.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/complete_onboarding_usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/get_avatars_usecase.dart';
import 'package:deaflypedia_v2/features/auth/domain/usecases/watch_auth_status_usecase.dart';
import 'package:deaflypedia_v2/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:deaflypedia_v2/features/auth/presentation/bloc/onboarding/onboarding_cubit.dart';
import 'package:deaflypedia_v2/features/home/data/data_sources/home_local_data_source.dart';
import 'package:deaflypedia_v2/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:deaflypedia_v2/features/home/data/repository/home_repository_impl.dart';
import 'package:deaflypedia_v2/features/home/domain/repository/home_repository.dart';
import 'package:deaflypedia_v2/features/home/domain/usecases/claim_daily_bonus_usecase.dart';
import 'package:deaflypedia_v2/features/home/domain/usecases/home_coach_mark_usecases.dart';
import 'package:deaflypedia_v2/features/home/domain/usecases/watch_category_progress_usecase.dart';
import 'package:deaflypedia_v2/features/home/domain/usecases/watch_user_stats_usecase.dart';
import 'package:deaflypedia_v2/features/home/presentation/bloc/beranda_cubit.dart';
import 'package:deaflypedia_v2/features/leaderboard/data/data_sources/leaderboard_remote_data_source.dart';
import 'package:deaflypedia_v2/features/leaderboard/data/repository/leaderboard_repository_impl.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/repository/leaderboard_repository.dart';
import 'package:deaflypedia_v2/features/leaderboard/domain/usecases/watch_leaderboard_usecase.dart';
import 'package:deaflypedia_v2/features/leaderboard/presentation/bloc/leaderboard_cubit.dart';
import 'package:deaflypedia_v2/features/lesson/data/data_sources/lesson_remote_data_source.dart';
import 'package:deaflypedia_v2/features/lesson/data/repository/lesson_repository_impl.dart';
import 'package:deaflypedia_v2/features/lesson/domain/repository/lesson_repository.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/get_lesson_detail_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/get_next_lesson_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/submit_lesson_result_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/domain/usecases/watch_lessons_usecase.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson/lesson_bloc.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson_list/lesson_list_cubit.dart';
import 'package:deaflypedia_v2/features/lesson/presentation/bloc/lesson_result/lesson_result_cubit.dart';
import 'package:deaflypedia_v2/features/profile/data/data_sources/profile_remote_data_source.dart';
import 'package:deaflypedia_v2/features/profile/data/repository/profile_repository_impl.dart';
import 'package:deaflypedia_v2/features/profile/domain/repository/profile_repository.dart';
import 'package:deaflypedia_v2/features/profile/domain/usecases/delete_account_usecase.dart';
import 'package:deaflypedia_v2/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:deaflypedia_v2/features/profile/domain/usecases/update_avatar_usecase.dart';
import 'package:deaflypedia_v2/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:deaflypedia_v2/features/profile/presentation/bloc/avatar_picker/avatar_picker_cubit.dart';
import 'package:deaflypedia_v2/features/profile/presentation/bloc/profile/profile_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt sl = GetIt.instance;

Future<void> configureDependencies() async {
  await _initCore();
  _initAuth();
  _initHome();
  _initLesson();
  _initLeaderboard();
  _initAlphabet();
  _initProfile();
}

Future<void> _initCore() async {
  final (prefs, appInfo) = await (
    SharedPreferences.getInstance(),
    AppInfo.load(),
  ).wait;

  sl
    ..registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance)
    ..registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance)
    ..registerLazySingleton<SharedPreferences>(() => prefs)
    ..registerSingleton<AppInfo>(appInfo)
    ..registerLazySingleton<PrefsService>(() => PrefsService(sl()))
    ..registerLazySingleton<Connectivity>(Connectivity.new)
    ..registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()))
    ..registerFactory(() => NetworkCubit(sl()));
}

void _initAuth() {
  sl
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<UserRemoteDataSource>(
      () => UserRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<AvatarRemoteDataSource>(
      () => AvatarRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        authDataSource: sl(),
        userDataSource: sl(),
        avatarDataSource: sl(),
      ),
    )
    ..registerLazySingleton(() => WatchAuthStatusUseCase(sl()))
    ..registerLazySingleton(() => GetAvatarsUseCase(sl()))
    ..registerLazySingleton(() => CompleteOnboardingUseCase(sl()))
    ..registerFactory(() => AuthBloc(sl()))
    ..registerFactory(
      () => OnboardingCubit(getAvatars: sl(), completeOnboarding: sl()),
    );
}

void _initHome() {
  sl
    ..registerLazySingleton<HomeRemoteDataSource>(
      () => HomeRemoteDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<HomeLocalDataSource>(
      () => HomeLocalDataSourceImpl(sl()),
    )
    ..registerLazySingleton<HomeRepository>(
      () => HomeRepositoryImpl(remote: sl(), local: sl()),
    )
    ..registerLazySingleton(() => WatchUserStatsUseCase(sl()))
    ..registerLazySingleton(() => WatchCategoryProgressUseCase(sl()))
    ..registerLazySingleton(() => ClaimDailyBonusUseCase(sl()))
    ..registerLazySingleton(() => IsHomeCoachMarkShownUseCase(sl()))
    ..registerLazySingleton(() => MarkHomeCoachMarkShownUseCase(sl()))
    ..registerFactory(
      () => BerandaCubit(
        watchUserStats: sl(),
        watchCategoryProgress: sl(),
        claimDailyBonus: sl(),
        isCoachMarkShown: sl(),
        markCoachMarkShown: sl(),
      ),
    );
}

void _initLesson() {
  sl
    ..registerLazySingleton<LessonRemoteDataSource>(
      () => LessonRemoteDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<LessonRepository>(() => LessonRepositoryImpl(sl()))
    ..registerLazySingleton(() => WatchLessonsUseCase(sl()))
    ..registerLazySingleton(() => GetLessonDetailUseCase(sl()))
    ..registerLazySingleton(() => SubmitLessonResultUseCase(sl()))
    ..registerLazySingleton(() => GetNextLessonUseCase(sl()))
    ..registerFactory(() => LessonListCubit(sl()))
    ..registerFactory(() => LessonResultCubit(sl()))
    ..registerFactoryParam<LessonBloc, LessonRef, void>(
      (lesson, _) => LessonBloc(
        lesson: lesson,
        getLessonDetail: sl(),
        submitLessonResult: sl(),
      ),
    );
}

void _initLeaderboard() {
  sl
    ..registerLazySingleton<LeaderboardRemoteDataSource>(
      () => LeaderboardRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<LeaderboardRepository>(
      () => LeaderboardRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => WatchLeaderboardUseCase(sl()))
    ..registerFactory(() => LeaderboardCubit(sl()));
}

void _initAlphabet() {
  sl
    ..registerLazySingleton<AlphabetRemoteDataSource>(
      () => AlphabetRemoteDataSourceImpl(sl()),
    )
    ..registerLazySingleton<AlphabetRepository>(
      () => AlphabetRepositoryImpl(sl()),
    )
    ..registerLazySingleton(() => GetAlphabetSignUseCase(sl()))
    ..registerFactory(() => AlphabetDetailCubit(sl()));
}

void _initProfile() {
  sl
    ..registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(remote: sl(), prefs: sl()),
    )
    ..registerLazySingleton(() => GetProfileUseCase(sl()))
    ..registerLazySingleton(() => UpdateProfileUseCase(sl()))
    ..registerLazySingleton(() => UpdateAvatarUseCase(sl()))
    ..registerLazySingleton(() => DeleteAccountUseCase(sl()))
    ..registerFactory(
      () => ProfileCubit(
        getProfile: sl(),
        updateProfile: sl(),
        updateAvatar: sl(),
        deleteAccount: sl(),
      ),
    )
    ..registerFactory(() => AvatarPickerCubit(sl()));
}
