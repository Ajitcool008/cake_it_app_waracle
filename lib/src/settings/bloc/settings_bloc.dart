import 'package:flutter_bloc/flutter_bloc.dart';
import '../settings_service.dart';
import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsService _settingsService;

  SettingsBloc(this._settingsService) : super(const SettingsState()) {
    on<SettingsLoaded>(_onSettingsLoaded);
    on<ThemeModeChanged>(_onThemeModeChanged);
  }

  Future<void> _onSettingsLoaded(
    SettingsLoaded event,
    Emitter<SettingsState> emit,
  ) async {
    final themeMode = await _settingsService.themeMode();
    emit(state.copyWith(themeMode: themeMode));
  }

  Future<void> _onThemeModeChanged(
    ThemeModeChanged event,
    Emitter<SettingsState> emit,
  ) async {
    if (event.themeMode == state.themeMode) return;

    emit(state.copyWith(themeMode: event.themeMode));
    await _settingsService.updateThemeMode(event.themeMode);
  }
}
