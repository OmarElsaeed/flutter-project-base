import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_stats.freezed.dart';

/// STUB domain entity. Mirrors the auth pattern (pure Dart, no JSON).
@freezed
class DashboardStats with _$DashboardStats {
  const factory DashboardStats({
    required int totalUsers,
    required int activeSessions,
  }) = _DashboardStats;
}
