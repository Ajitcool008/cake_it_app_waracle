import 'package:flutter/material.dart';

import 'src/app.dart';
import 'src/features/cake/data/cake_repository.dart';
import 'src/settings/settings_service.dart';

void main() async {
  // Set up the SettingsService, which will be used by SettingsBloc.
  final settingsService = SettingsService();

  final cakeRepository = CakeRepository();

  runApp(MyApp(
    settingsService: settingsService,
    cakeRepository: cakeRepository,
  ));
}
