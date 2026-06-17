import 'package:get_it/get_it.dart';

import '../../core/network/api_client.dart';
import 'data/repositories/profile_repository_impl.dart';
import 'data/sources/profile_remote_data_source.dart';
import 'domain/repositories/profile_repository.dart';
import 'presentation/cubit/profile_cubit.dart';

/// STUB feature wiring — same structure as `auth_injection.dart` (hard rule 3).
void registerProfileDependencies(GetIt getIt) {
  getIt
    ..registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSourceImpl(getIt<ApiClient>().dio),
    )
    ..registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(getIt<ProfileRemoteDataSource>()),
    )
    ..registerFactory<ProfileCubit>(
      () => ProfileCubit(getIt<ProfileRepository>()),
    );
}
