import 'package:get_it/get_it.dart';

import '../../core/network/api_client.dart';
import 'data/repositories/home_repository_impl.dart';
import 'data/sources/home_remote_data_source.dart';
import 'domain/repositories/home_repository.dart';
import 'presentation/cubit/home_cubit.dart';

/// STUB feature wiring — same structure as `auth_injection.dart` (hard rule 3).
void registerHomeDependencies(GetIt getIt) {
  getIt
    ..registerLazySingleton<HomeRemoteDataSource>(
      () => HomeRemoteDataSourceImpl(getIt<ApiClient>().dio),
    )
    ..registerLazySingleton<HomeRepository>(
      () => HomeRepositoryImpl(getIt<HomeRemoteDataSource>()),
    )
    // Screen-scoped Cubit -> a factory (fresh instance per screen).
    ..registerFactory<HomeCubit>(() => HomeCubit(getIt<HomeRepository>()));
}
