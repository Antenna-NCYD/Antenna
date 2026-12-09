import 'dart:io';

import 'package:antenna/data/repositories/settings_repository.dart';
import 'package:antenna/ui/core/themes/app_theme.dart';
import 'package:antenna/ui/core/themes/theme_modifier.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'config/environment.dart';
import 'config/logging.dart';
import 'data/service/database/app_database.dart';
import 'data/rust/api/antenna_config.dart';
import 'data/rust/frb_generated.dart';
import 'l10n/app_localizations.dart';
import 'ui/app/app_session.dart';
import 'ui/app/app_start.dart';
import 'ui/core/locale_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await RustLib.init();
  } catch (error, stackTrace) {
    debugPrint('Rust library failed to load: $error\n$stackTrace');
    await debugPrintDone;
    exit(1);
  }
  setupLogging();
  if (!kDebugMode) {
    final englishL10n = await AppLocalizations.delegate.load(
      const Locale('en'),
    );

    configureErrorWidget(englishL10n.unexpectedErrorMessage);
  }
  Logger('antenna.AppBootstrapper').info(
    'App starting (${kReleaseMode ? 'release' : 'debug'}, ${defaultTargetPlatform.name})',
  );

  final config = AppConfig.current();
  final database = AppDatabase.defaults(config);

  final appDataDir = await getApplicationSupportDirectory();

  final antennaConfig = AntennaConfig(appDataDir: appDataDir.path);

  final settingsRepository = SettingsRepository(SharedPreferencesAsync());

  Locale initialLocale = const Locale('en');

  try {
    final languageCode = await settingsRepository.getLanguageCode();

    if (languageCode != null) {
      final savedLocale = Locale(languageCode);

      if (AppLocalizations.supportedLocales.contains(savedLocale)) {
        initialLocale = savedLocale;
      }
    }
  } catch (error, stackTrace) {
    Logger('antenna.locale.startup').warning(
      'Failed to load the app language preference; using English',
      error,
      stackTrace,
    );
  }

  runApp(
    ChangeNotifierProvider(
      create: (_) =>
          LocaleController(settingsRepository, initialLocale: initialLocale),
      child: MyApp(
        config: config,
        database: database,
        antennaConfig: antennaConfig,
      ),
    ),
  );
}

void configureErrorWidget(String message) {
  ErrorWidget.builder = (details) =>
      Center(child: Text(message, textDirection: TextDirection.ltr));
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.config,
    required this.database,
    required this.antennaConfig,
  });

  final AppConfig config;
  final AppDatabase database;
  final AntennaConfig antennaConfig;

  @override
  Widget build(BuildContext context) {
    final localController = context.watch<LocaleController>();
    return ChangeNotifierProvider<ThemeNotifier>(
      create: (_) => ThemeNotifier(),
      child: Consumer<ThemeNotifier>(
        builder: (context, themeNotifier, _) {
          return MaterialApp(
            title: 'Antenna',
            locale: localController.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: themeNotifier.isDarkMode
                ? ThemeMode.dark
                : ThemeMode.light,
            themeAnimationDuration: Duration.zero,
            builder: (context, navigator) => AppStart(
              config: config,
              database: database,
              antennaConfig: antennaConfig,
              navigator: navigator,
            ),
            home: const AppSession(),
          );
        },
      ),
    );
  }
}
