// Smoke test for the canonical LoginScreen. The default counter test that
// `flutter create` generates is replaced because this project has no MyApp.
import 'package:base/core/router/app_router.dart';
import 'package:base/features/auth/domain/repositories/auth_repository.dart';
import 'package:base/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:base/features/auth/presentation/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  testWidgets('LoginScreen renders its fields and call-to-action',
      (tester) async {
    final repository = MockAuthRepository();

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<AuthCubit>(
          create: (_) => AuthCubit(repository),
          child: const LoginScreen(),
        ),
      ),
    );

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Log in'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
  });

  testWidgets('router redirects an unauthenticated user to LoginScreen',
      (tester) async {
    final repository = MockAuthRepository();
    // AuthCubit stays in its initial (not-authenticated) state.
    final authCubit = AuthCubit(repository);
    final router = createAppRouter(authCubit);

    await tester.pumpWidget(
      BlocProvider<AuthCubit>.value(
        value: authCubit,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();

    // initialLocation is /home, but the redirect guard sends us to /login.
    expect(find.byType(LoginScreen), findsOneWidget);

    await authCubit.close();
  });
}
