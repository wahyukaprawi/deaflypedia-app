import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:deaflypedia_v2/core/storage/prefs_service.dart';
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
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt sl = GetIt.instance;

Future<void> configureDependencies() async {
  await _initCore();
  _initAuth();
}

Future<void> _initCore() async {
  final prefs = await SharedPreferences.getInstance();

  sl
    ..registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance)
    ..registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance)
    ..registerLazySingleton<SharedPreferences>(() => prefs)
    ..registerLazySingleton<PrefsService>(() => PrefsService(sl()));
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
