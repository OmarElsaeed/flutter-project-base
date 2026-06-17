/// Route paths (`/kebab-case`) exposed as `AppRoutes.camelCase` constants.
/// Declaring them here — not as string literals scattered across screens — means
/// a route rename touches exactly one place.
abstract final class AppRoutes {
  const AppRoutes._();

  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String settings = '/settings';
}
