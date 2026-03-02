import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import '../../../../../core/theme/theme_cubit.dart';

@RoutePage()
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          // ── Appearance Section ───────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Appearance',
              style: theme.textTheme.labelLarge?.copyWith(
                color: colorScheme.primary,
              ),
            ),
          ),

          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              return Column(
                children: [
                  RadioListTile<ThemeMode>(
                    title: const Text('System Default'),
                    subtitle: const Text('Follow system theme'),
                    secondary: const Icon(Icons.brightness_auto),
                    value: ThemeMode.system,
                    groupValue: themeMode,
                    onChanged: (value) =>
                        context.read<ThemeCubit>().setTheme(ThemeMode.system),
                  ),
                  RadioListTile<ThemeMode>(
                    title: const Text('Light Mode'),
                    secondary: const Icon(Icons.light_mode),
                    value: ThemeMode.light,
                    groupValue: themeMode,
                    onChanged: (value) =>
                        context.read<ThemeCubit>().setTheme(ThemeMode.light),
                  ),
                  RadioListTile<ThemeMode>(
                    title: const Text('Dark Mode'),
                    secondary: const Icon(Icons.dark_mode),
                    value: ThemeMode.dark,
                    groupValue: themeMode,
                    onChanged: (value) =>
                        context.read<ThemeCubit>().setTheme(ThemeMode.dark),
                  ),
                ],
              );
            },
          ),

          const Divider(),

          // ── About Section ────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'About',
              style: theme.textTheme.labelLarge?.copyWith(
                color: colorScheme.primary,
              ),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('AI Study Companion'),
            subtitle: const Text('Version 1.0.0'),
          ),

          ListTile(
            leading: const Icon(Icons.auto_awesome),
            title: const Text('Powered by Gemini AI'),
            subtitle: const Text('Google ML Kit + Gemini 1.5 Flash'),
          ),
        ],
      ),
    );
  }
}