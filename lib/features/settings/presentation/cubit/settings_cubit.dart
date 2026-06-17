import 'package:flutter_bloc/flutter_bloc.dart';

import 'settings_state.dart';

/// STUB Cubit.
///
/// TODO(team): persist via `shared_preferences` (the storage-split home for
/// simple flags) and add a bloc_test before this Cubit is "done" — hard rule 5.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(const SettingsState());

  void toggleDarkMode() => emit(state.copyWith(isDarkMode: !state.isDarkMode));

  void setLanguage(String languageCode) =>
      emit(state.copyWith(languageCode: languageCode));
}
