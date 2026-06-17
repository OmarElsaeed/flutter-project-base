import 'package:dio/dio.dart';

import '../../../../core/error/exceptions.dart';
import '../models/dashboard_stats_model.dart';

/// STUB data source. Throws typed exceptions like [AuthRemoteDataSource]; the
/// endpoint below is illustrative.
abstract interface class HomeRemoteDataSource {
  Future<DashboardStatsModel> getDashboardStats();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  const HomeRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<DashboardStatsModel> getDashboardStats() async {
    // TODO(team): replace with the real endpoint + error mapping (see
    // AuthRemoteDataSourceImpl for the full pattern).
    try {
      final response =
          await _dio.get<Map<String, dynamic>>('/dashboard/stats');
      final data = response.data;
      if (data == null) throw const ServerException('Empty response');
      return DashboardStatsModel.fromJson(data);
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Failed to load dashboard');
    }
  }
}
