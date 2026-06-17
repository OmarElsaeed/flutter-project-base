import 'package:get_it/get_it.dart';

import 'presentation/cubit/settings_cubit.dart';

/// STUB feature wiring (hard rule 3). Settings has no data layer yet, so this
/// only registers the screen-scoped Cubit.
void registerSettingsDependencies(GetIt getIt) {
  getIt.registerFactory<SettingsCubit>(SettingsCubit.new);
}
