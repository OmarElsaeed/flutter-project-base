import 'package:fpdart/fpdart.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../models/profile_model.dart';
import '../sources/profile_remote_data_source.dart';

/// STUB impl mirroring [AuthRepositoryImpl].
class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._remoteDataSource);

  final ProfileRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, Profile>> getProfile() async {
    try {
      final model = await _remoteDataSource.getProfile();
      return Right(model.toDomain());
    } on NetworkException {
      return const Left(Failure.network());
    } on ServerException catch (e) {
      return Left(Failure.server(message: e.message));
    } on AppException catch (e) {
      return Left(Failure.unknown(e.message));
    }
  }
}
