import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'localization/app_localizations.dart';

import 'package:go_router/go_router.dart';

import 'features/cake/bloc/cake_bloc.dart';
import 'features/cake/bloc/cake_event.dart';
import 'features/cake/data/cake_repository.dart';
import 'features/cake/domain_cake.dart';
import 'features/cake/presentation/cake_details_view.dart';
import 'features/cake/presentation/cake_list_view.dart';
import 'settings/bloc/settings_bloc.dart';
import 'settings/bloc/settings_event.dart';
import 'settings/bloc/settings_state.dart';
import 'settings/settings_service.dart';
import 'settings/settings_view.dart';

/// The Widget that configures your application.
class MyApp extends StatefulWidget {
  const MyApp({
    super.key,
    required this.settingsService,
    required this.cakeRepository,
  });

  final SettingsService settingsService;
  final CakeRepository cakeRepository;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const CakeListView(),
          routes: [
            GoRoute(
              path: 'details',
              builder: (context, state) {
                final cake = state.extra as Cake;
                return CakeDetailsView(cake: cake);
              },
            ),
          ],
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsView(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => CakeBloc(
            cakeRepository: widget.cakeRepository,
          )..add(CakeFetched()),
        ),
        BlocProvider(
          create: (context) => SettingsBloc(
            widget.settingsService,
          )..add(SettingsLoaded()),
        ),
      ],
      child: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (BuildContext context, SettingsState state) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            restorationScopeId: 'app',
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            onGenerateTitle: (BuildContext context) =>
                AppLocalizations.of(context)!.appTitle,
            theme: ThemeData(
              useMaterial3: true,
              colorSchemeSeed: Colors.amber,
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              colorSchemeSeed: Colors.amber,
              brightness: Brightness.dark,
            ),
            themeMode: state.themeMode,
            routerConfig: _router,
          );
        },
      ),
    );
  }
}
