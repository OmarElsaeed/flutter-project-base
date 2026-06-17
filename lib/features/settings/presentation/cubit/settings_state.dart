import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_state.freezed.dart';

/// STUB settings state.
///
/// WHY a single data-class state here (not a union): settings is genuinely a
/// record of independent flags, not a set of mutually-exclusive async phases.
/// The "no boolean-flag soup" rule targets `isLoading`/`hasError` async states —
/// it does not forbid modelling actual settings as fields.
@freezed
class SettingsState with _$SettingsState {
  const factory SettingsState({
    @Default(false) bool isDarkMode,
    @Default('en') String languageCode,
  }) = _SettingsState;
}
