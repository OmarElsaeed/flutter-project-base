import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/cubit/auth_state.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import 'app_routes.dart';

/// Builds the app's [GoRouter].
///
/// WHY auth gating lives HERE, not per screen: a single [GoRouter.redirect]
/// reading [AuthCubit] is the one source of truth for "who can see what". No
/// screen can forget to guard itself, and there are no scattered auth checks
/// (architecture decision). `core` depending on the auth feature is fine —
/// this is the composition root; the rule that forbids cross-imports is about
/// one *feature* reaching into another.
GoRouter createAppRouter(AuthCubit authCubit) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    // Re-evaluate [redirect] whenever auth state changes (login/logout/expiry).
    refreshListenable: GoRouterRefreshStream(authCubit.stream),
    redirect: (context, state) {
      final isAuthenticated = authCubit.state is AuthAuthenticated;
      final location = state.matchedLocation;
      final isOnAuthRoute =
          location == AppRoutes.login || location == AppRoutes.register;

      // Unauthenticated users are always funneled to /login...
      if (!isAuthenticated && !isOnAuthRoute) return AppRoutes.login;
      // ...and authenticated users can't sit on the login/register screens.
      if (isAuthenticated && isOnAuthRoute) return AppRoutes.home;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}

/// Adapts a Bloc/Cubit [Stream] into the [Listenable] GoRouter wants for
/// `refreshListenable`, so route guards re-run on every state change.
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
