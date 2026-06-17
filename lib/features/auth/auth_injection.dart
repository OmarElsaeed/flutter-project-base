import 'package:get_it/get_it.dart';

import '../../core/network/api_client.dart';
import '../../core/storage/secure_storage_service.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/sources/auth_remote_data_source.dart';
import 'domain/repositories/auth_repository.dart';
import 'presentation/cubit/auth_cubit.dart';

/// Wires the auth object graph. Called once from `core/di/injection.dart`.
///
/// Registration order mirrors the dependency direction data -> domain ->
/// presentation. Each feature has exactly one of these files (hard rule 3).
void registerAuthDependencies(GetIt getIt) {
  getIt
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(getIt<ApiClient>().dio),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        remoteDataSource: getIt<AuthRemoteDataSource>(),
        secureStorage: getIt<SecureStorageService>(),
      ),
    )
    // AuthCubit is app-global: the root provider and the router's redirect read
    // the SAME instance, so it is a lazy singleton (not a per-screen factory).
    ..registerLazySingleton<AuthCubit>(
      () => AuthCubit(getIt<AuthRepository>()),
    );
}
