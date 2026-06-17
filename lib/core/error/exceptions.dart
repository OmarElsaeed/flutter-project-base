/// Data-layer exceptions.
///
/// WHY THIS BOUNDARY EXISTS: the data layer (Dio, storage) *throws* these on
/// failure. They are caught inside each `*RepositoryImpl` and mapped to typed
/// [Failure]/[AuthFailure] values so that raw exceptions NEVER escape into the
/// domain or presentation layers. Keeping exceptions separate from failures
/// keeps the domain ignorant of transport details (HTTP, status codes, Hive).
class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

class ServerException extends AppException {
  const ServerException([super.message = 'Server error', this.statusCode]);

  final int? statusCode;
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'No internet connection']);
}

class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'Unauthorized']);
}

class InvalidCredentialsException extends AppException {
  const InvalidCredentialsException([super.message = 'Invalid credentials']);
}

class CacheException extends AppException {
  const CacheException([super.message = 'Cache error']);
}
