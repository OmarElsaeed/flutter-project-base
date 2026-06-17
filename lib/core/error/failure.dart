import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

/// Generic, app-wide domain error type.
///
/// WHY: repositories return `Either<Failure, T>`, and presentation/domain code
/// branches on these typed cases instead of inspecting raw exceptions — so UI
/// never touches Dio or storage error types. Features with richer error needs
/// (e.g. auth distinguishing "bad password" from "offline") define their own
/// failure union; this is the default used by core and simple features.
@freezed
class Failure with _$Failure {
  const factory Failure.server({String? message, int? statusCode}) =
      ServerFailure;
  const factory Failure.network() = NetworkFailure;
  const factory Failure.unauthorized() = UnauthorizedFailure;
  const factory Failure.cache([String? message]) = CacheFailure;
  const factory Failure.unknown([String? message]) = UnknownFailure;
}

/// Human-readable message for the UI. Kept here so every call site renders the
/// same copy for the same failure.
extension FailureMessage on Failure {
  String get message => when(
        server: (msg, _) => msg ?? 'Something went wrong on our end.',
        network: () => 'No internet connection.',
        unauthorized: () => 'Your session has expired. Please log in again.',
        cache: (msg) => msg ?? 'Could not read local data.',
        unknown: (msg) => msg ?? 'Something went wrong. Please try again.',
      );
}
