import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../localization/app_localizations.dart';
import 'bloc/settings_bloc.dart';
import 'bloc/settings_event.dart';
import 'bloc/settings_state.dart';

/// Displays the various settings that can be customized by the user.
///
/// When a user changes a setting, the SettingsBloc is updated and
/// Widgets that listen to the SettingsBloc are rebuilt.
class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  static const routeName = '/settings';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsTitle),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        // Glue the SettingsBloc to the theme selection DropdownButton.
        //
        // When a user selects a theme from the dropdown list, the
        // SettingsBloc is updated, which rebuilds the MaterialApp.
        child: BlocBuilder<SettingsBloc, SettingsState>(
          builder: (context, state) {
            return DropdownButton<ThemeMode>(
              // Read the selected themeMode from the state
              value: state.themeMode,
              // Call the updateThemeMode method any time the user selects a theme.
              onChanged: (ThemeMode? newThemeMode) {
                if (newThemeMode != null) {
                  context
                      .read<SettingsBloc>()
                      .add(ThemeModeChanged(newThemeMode));
                }
              },
              items: [
                DropdownMenuItem(
                  value: ThemeMode.system,
                  child: Text(l10n.systemTheme),
                ),
                DropdownMenuItem(
                  value: ThemeMode.light,
                  child: Text(l10n.lightTheme),
                ),
                DropdownMenuItem(
                  value: ThemeMode.dark,
                  child: Text(l10n.darkTheme),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
