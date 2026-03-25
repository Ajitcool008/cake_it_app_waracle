import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:cake_it_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('End-to-end test', () {
    testWidgets('tap on a cake, go back, and change theme',
        (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Verify we are on the list view
      // Matching 'cakeListTitle' in app_en.arb
      expect(find.text('🎂CakeItApp🍰'), findsOneWidget);

      // Wait for at least one cake to appear
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Find the first cake tile. 
      final firstCake = find.byType(ListTile).first;
      expect(firstCake, findsOneWidget);

      // Tap on the first cake
      await tester.tap(firstCake);
      await tester.pumpAndSettle();

      // Verify we are on the details page
      expect(find.byType(CustomScrollView), findsOneWidget);

      // Go back
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Verify we are back on the list view
      expect(find.text('🎂CakeItApp🍰'), findsOneWidget);

      // Open settings
      final settingsButton = find.byIcon(Icons.settings);
      expect(settingsButton, findsOneWidget);
      await tester.tap(settingsButton);
      await tester.pumpAndSettle();

      // Verify we are on settings page
      // Matching 'settingsTitle' in app_en.arb
      expect(find.text('Settings'), findsOneWidget);

      // Find the theme dropdown
      final dropdown = find.byType(DropdownButton<ThemeMode>);
      expect(dropdown, findsOneWidget);

      // Tap the dropdown to open it
      await tester.tap(dropdown);
      await tester.pumpAndSettle();

      // Select Dark Theme
      // Matching 'darkTheme' in app_en.arb
      final darkThemeItem = find.text('Dark Theme').last;
      await tester.tap(darkThemeItem);
      await tester.pumpAndSettle();

      // Verify the dropdown value changed
      expect(find.text('Dark Theme'), findsOneWidget);
      
      // Go back to list view
      await tester.pageBack();
      await tester.pumpAndSettle();
      
      // Verify still on list view
      expect(find.text('🎂CakeItApp🍰'), findsOneWidget);
    });
  });
}
