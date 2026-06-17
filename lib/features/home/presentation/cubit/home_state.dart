import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/dashboard_stats.dart';

part 'home_state.freezed.dart';

/// STUB sealed state, same shape as [AuthState].
@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = HomeInitial;
  const factory HomeState.loading() = HomeLoading;
  const factory HomeState.loaded(DashboardStats stats) = HomeLoaded;
  const factory HomeState.error(Failure failure) = HomeError;
}
