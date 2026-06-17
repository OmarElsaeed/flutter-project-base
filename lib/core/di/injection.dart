import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/auth_injection.dart';
import '../../features/home/home_injection.dart';
import '../../features/profile/profile_injection.dart';
import '../../features/settings/settings_injection.dart';
import '../network/api_client.dart';
import '../storage/hive_service.dart';
import '../storage/secure_storage_service.dart';

/// The single service-locator instance.
final GetIt getIt = GetIt.instance;

/// Composition root.
///
/// Registration order matters: low-level externals and core services first,
/// then each feature's own graph via its `<feature>_injection.dart` (hard rule
/// 3 — exactly one registration entry point per feature, all called from here).
Future<void> configureDependencies() async {
  // --- External singletons ---
  getIt.registerSingleton<FlutterSecureStorage>(const FlutterSecureStorage());
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  // --- Core services ---
  getIt
    ..registerLazySingleton<SecureStorageService>(
      () => SecureStorageService(getIt<FlutterSecureStorage>()),
    )
    ..registerLazySingleton<HiveService>(HiveService.new)
    ..registerLazySingleton<ApiClient>(
      () => ApiClient(secureStorage: getIt<SecureStorageService>()),
    );

  // Open Hive boxes now that the service is registered (Hive itself was
  // initialised in main, before this runs).
  await getIt<HiveService>().openBoxes();

  // --- Features (one call per feature) ---
  registerAuthDependencies(getIt);
  registerHomeDependencies(getIt);
  registerProfileDependencies(getIt);
  registerSettingsDependencies(getIt);
}
