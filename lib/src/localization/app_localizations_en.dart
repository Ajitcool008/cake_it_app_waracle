// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'waracle_flutter_tech_test';

  @override
  String get cakeListTitle => '🎂CakeItApp🍰';

  @override
  String get failedToFetchCakes => 'Failed to fetch cakes';

  @override
  String get retry => 'Retry';

  @override
  String get noCakesFound => 'No cakes found';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get systemTheme => 'System Theme';

  @override
  String get lightTheme => 'Light Theme';

  @override
  String get darkTheme => 'Dark Theme';
}
