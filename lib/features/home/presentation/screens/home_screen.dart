import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';

/// STUB screen. Shows the full provide -> build -> render-state loop so the next
/// feature can copy it. The Cubit is provided here (per-screen), not at the root.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (_) => getIt<HomeCubit>()..load(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Home'),
          actions: [
            IconButton(
              icon: const Icon(Icons.person_outline),
              onPressed: () => context.go(AppRoutes.profile),
            ),
            IconButton(
              icon: const Icon(Icons.settings_outlined),
              onPressed: () => context.go(AppRoutes.settings),
            ),
          ],
        ),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return switch (state) {
              HomeLoaded(:final stats) => Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Dashboard', style: AppTextStyles.title),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'Total users: ${stats.totalUsers}',
                        style: AppTextStyles.body,
                      ),
                      Text(
                        'Active sessions: ${stats.activeSessions}',
                        style: AppTextStyles.body,
                      ),
                    ],
                  ),
                ),
              HomeError(:final failure) => AppErrorWidget(
                  message: failure.message,
                  onRetry: () => context.read<HomeCubit>().load(),
                ),
              _ => const AppLoading(),
            };
          },
        ),
      ),
    );
  }
}
