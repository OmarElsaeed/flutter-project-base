import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';

/// Root widget.
///
/// Exposes app-global Blocs and builds the router from the SAME [AuthCubit]
/// instance the router's redirect listens to (both resolve the get_it
/// singleton). `restoreSession()` is kicked off once from `create` (which runs
/// a single time), not from `build`.
class App extends StatelessWidget {
  App({super.key}) : _router = createAppRouter(getIt<AuthCubit>());

  final GoRouter _router;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (_) => getIt<AuthCubit>()..restoreSession(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Base',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: _router,
      ),
    );
  }
}
