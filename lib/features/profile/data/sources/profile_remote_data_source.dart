import 'package:dio/dio.dart';

import '../../../../core/error/exceptions.dart';
import '../models/profile_model.dart';

/// STUB data source.
abstract interface class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile();
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  const ProfileRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<ProfileModel> getProfile() async {
    // TODO(team): illustrative endpoint — replace when the API exists.
    try {
      final response = await _dio.get<Map<String, dynamic>>('/profile');
      final data = response.data;
      if (data == null) throw const ServerException('Empty response');
      return ProfileModel.fromJson(data);
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Failed to load profile');
    }
  }
}
