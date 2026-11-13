import 'package:antenna/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Loads the English settings title', (tester) async {
    await tester.pumpWidget(const _LocalizationTestApp(locale: Locale('en')));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Paramètres'), findsNothing);
  });

  testWidgets('Loads the French settings title', (tester) async {
    await tester.pumpWidget(const _LocalizationTestApp(locale: Locale('fr')));
    await tester.pumpAndSettle();

    expect(find.text('Paramètres'), findsOneWidget);
    expect(find.text('Settings'), findsNothing);
  });

  testWidgets('Falls back to English for an unsupported locale', (
    tester,
  ) async {
    await tester.pumpWidget(const _LocalizationTestApp(locale: Locale('es')));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Paramètres'), findsNothing);
  });
}

class _LocalizationTestApp extends StatelessWidget {
  const _LocalizationTestApp({required this.locale});

  final Locale locale;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context)!;

          return Scaffold(appBar: AppBar(title: Text(l10n.settingsTitle)));
        },
      ),
    );
  }
}
