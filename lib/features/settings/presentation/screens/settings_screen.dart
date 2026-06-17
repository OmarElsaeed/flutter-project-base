import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../cubit/settings_cubit.dart';
import '../cubit/settings_state.dart';

/// STUB screen. Demonstrates a self-provided, feature-local Cubit.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SettingsCubit>(
      create: (_) => getIt<SettingsCubit>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, state) {
            return ListView(
              children: [
                SwitchListTile(
                  title: const Text('Dark mode'),
                  value: state.isDarkMode,
                  onChanged: (_) =>
                      context.read<SettingsCubit>().toggleDarkMode(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
