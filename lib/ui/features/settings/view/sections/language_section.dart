import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../../extension/l10n_context.dart';
import '../../../../core/locale_controller.dart';
import '../../../../core/widgets/section_card.dart';

class LanguageSection extends StatelessWidget {
  const LanguageSection({super.key});

  String _languageName(Locale locale) {
    return lookupAppLocalizations(locale).languageName;
  }

  Future<void> _selectLanguage(
    BuildContext context,
    String? languageCode,
  ) async {
    if (languageCode == null) return;

    final localeController = context.read<LocaleController>();
    final messenger = ScaffoldMessenger.of(context);
    final errorMessage = context.l10n.languageSaveError;

    final saved = await localeController.setLocale(Locale(languageCode));

    if (!saved) messenger.showSnackBar(SnackBar(content: Text(errorMessage)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final localeController = context.watch<LocaleController>();

    return SectionCard(
      title: l10n.languageSectionTitle,
      children: [
        ListTile(
          leading: const Icon(Icons.language_outlined),
          title: Text(l10n.languageSectionTitle),
          trailing: DropdownButton<String>(
            value: localeController.locale.languageCode,
            underline: const SizedBox.shrink(),
            focusColor: Colors.transparent,
            items: [
              for (final locale in AppLocalizations.supportedLocales)
                DropdownMenuItem<String>(
                  value: locale.languageCode,
                  child: Text(_languageName(locale)),
                ),
            ],
            onChanged: localeController.isSaving
                ? null
                : (code) => _selectLanguage(context, code),
          ),
        ),
      ],
    );
  }
}
