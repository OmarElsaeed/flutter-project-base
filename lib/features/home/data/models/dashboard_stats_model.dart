import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/dashboard_stats.dart';

part 'dashboard_stats_model.freezed.dart';
part 'dashboard_stats_model.g.dart';

/// STUB wire model. Same freezed + json_serializable + `toDomain()` pattern as
/// [UserModel] in the auth feature.
@freezed
class DashboardStatsModel with _$DashboardStatsModel {
  const factory DashboardStatsModel({
    @JsonKey(name: 'total_users') required int totalUsers,
    @JsonKey(name: 'active_sessions') required int activeSessions,
  }) = _DashboardStatsModel;

  factory DashboardStatsModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardStatsModelFromJson(json);
}

extension DashboardStatsModelX on DashboardStatsModel {
  DashboardStats toDomain() => DashboardStats(
        totalUsers: totalUsers,
        activeSessions: activeSessions,
      );
}
