import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cake_it_app/src/settings/bloc/settings_bloc.dart';
import 'package:cake_it_app/src/settings/bloc/settings_event.dart';
import 'package:cake_it_app/src/settings/bloc/settings_state.dart';
import 'package:cake_it_app/src/settings/settings_service.dart';

class MockSettingsService extends Mock implements SettingsService {}

void main() {
  late SettingsService settingsService;
  late SettingsBloc settingsBloc;

  setUp(() {
    settingsService = MockSettingsService();
    settingsBloc = SettingsBloc(settingsService);
  });

  tearDown(() {
    settingsBloc.close();
  });

  group('SettingsBloc', () {
    test('initial state is SettingsState()', () {
      expect(settingsBloc.state, const SettingsState());
    });

    blocTest<SettingsBloc, SettingsState>(
      'emits [ThemeMode.light] when SettingsLoaded is added',
      build: () {
        when(() => settingsService.themeMode()).thenAnswer((_) async => ThemeMode.light);
        return settingsBloc;
      },
      act: (bloc) => bloc.add(SettingsLoaded()),
      expect: () => [
        const SettingsState(themeMode: ThemeMode.light),
      ],
      verify: (_) {
        verify(() => settingsService.themeMode()).called(1);
      },
    );

    blocTest<SettingsBloc, SettingsState>(
      'emits [ThemeMode.dark] when ThemeModeChanged is added',
      build: () {
        when(() => settingsService.updateThemeMode(ThemeMode.dark)).thenAnswer((_) async {});
        return settingsBloc;
      },
      act: (bloc) => bloc.add(const ThemeModeChanged(ThemeMode.dark)),
      expect: () => [
        const SettingsState(themeMode: ThemeMode.dark),
      ],
      verify: (_) {
        verify(() => settingsService.updateThemeMode(ThemeMode.dark)).called(1);
      },
    );

    blocTest<SettingsBloc, SettingsState>(
      'emits nothing if new theme is same as current theme',
      seed: () => const SettingsState(themeMode: ThemeMode.dark),
      build: () => settingsBloc,
      act: (bloc) => bloc.add(const ThemeModeChanged(ThemeMode.dark)),
      expect: () => [],
    );
  });
}
