import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failure.dart';
import '../entities/profile.dart';

/// STUB contract.
abstract interface class ProfileRepository {
  Future<Either<Failure, Profile>> getProfile();
}
