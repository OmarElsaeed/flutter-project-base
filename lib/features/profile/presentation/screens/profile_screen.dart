import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';

/// STUB screen mirroring [HomeScreen].
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProfileCubit>(
      create: (_) => getIt<ProfileCubit>()..load(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            return switch (state) {
              ProfileLoaded(:final profile) => Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(profile.displayName, style: AppTextStyles.title),
                      if (profile.bio != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Text(profile.bio!, style: AppTextStyles.body),
                      ],
                    ],
                  ),
                ),
              ProfileError(:final failure) => AppErrorWidget(
                  message: failure.message,
                  onRetry: () => context.read<ProfileCubit>().load(),
                ),
              _ => const AppLoading(),
            };
          },
        ),
      ),
    );
  }
}
