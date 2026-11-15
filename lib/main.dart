import 'dart:io';

import 'package:antenna/data/repositories/settings_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'config/environment.dart';
import 'config/logging.dart';
import 'data/service/database/app_database.dart';
import 'data/rust/api/antenna_config.dart';
import 'data/rust/frb_generated.dart';
import 'ui/core/ui/app_start.dart';
import 'l10n/app_localizations.dart';
import 'ui/core/ui/locale_controller.dart';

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
  ErrorWidget.builder = (details) => Center(
    child: Text(
      message,
      textDirection: TextDirection.ltr,
    ),
  );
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

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final localController = context.watch<LocaleController>();

    return MaterialApp(
      title: 'Antenna',
      locale: localController.locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: const Color(0xFF685BE2)),
      ),
      builder: (context, navigator) => AppStart(
        config: config,
        database: database,
        antennaConfig: antennaConfig,
        navigator: navigator,
      ),
      home: const AppSession(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: .center,
        ),
      ),
    );
  }
}
