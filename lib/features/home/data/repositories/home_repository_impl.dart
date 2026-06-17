import 'package:fpdart/fpdart.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/dashboard_stats.dart';
import '../../domain/repositories/home_repository.dart';
import '../models/dashboard_stats_model.dart';
import '../sources/home_remote_data_source.dart';

/// STUB impl. Mirrors [AuthRepositoryImpl]: catch data-layer exceptions, map to
/// typed [Failure]s, return `Either` — never let an exception escape.
class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._remoteDataSource);

  final HomeRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, DashboardStats>> getDashboardStats() async {
    try {
      final model = await _remoteDataSource.getDashboardStats();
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
