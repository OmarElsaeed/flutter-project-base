import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/dashboard_stats.dart';

/// STUB contract. Returns the generic core [Failure] (this feature has no
/// special error cases yet — auth shows how to introduce a feature-specific
/// failure when one is needed).
abstract interface class HomeRepository {
  Future<Either<Failure, DashboardStats>> getDashboardStats();
}
