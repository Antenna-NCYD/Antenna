import 'package:flutter/material.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/section_divider.dart';

enum MicrophoneOption { defaultMicrophone, headsetMicrophone }

enum SpeakerOption { defaultSpeaker, headphones }

class AudioSection extends StatefulWidget {
  const AudioSection({super.key});

  @override
  State<AudioSection> createState() => _AudioSectionState();
}

class _AudioSectionState extends State<AudioSection> {
  MicrophoneOption _microphone = MicrophoneOption.defaultMicrophone;
  SpeakerOption _speaker = SpeakerOption.defaultSpeaker;

  void _selectMicrophone(MicrophoneOption? value) {
    if (value == null) return;
    setState(() => _microphone = value);
  }

  void _selectSpeaker(SpeakerOption? value) {
    if (value == null) return;
    setState(() => _speaker = value);
  }

  String _microphoneLabel(MicrophoneOption option) {
    final l10n = AppLocalizations.of(context);
    return switch (option) {
      MicrophoneOption.defaultMicrophone => l10n.defaultMicrophoneOption,
      MicrophoneOption.headsetMicrophone => l10n.headsetMicrophoneOption,
    };
  }

  String _speakerLabel(SpeakerOption option) {
    final l10n = AppLocalizations.of(context);
    return switch (option) {
      SpeakerOption.defaultSpeaker => l10n.defaultSpeakerOption,
      SpeakerOption.headphones => l10n.headphonesOption,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SectionCard(
      title: l10n.inputOutputSectionTitle,
      children: [
        ListTile(
          leading: const Icon(Icons.mic_none),
          title: Text(l10n.microphoneLabel),
          trailing: _OptionDropdown<MicrophoneOption>(
            value: _microphone,
            options: MicrophoneOption.values,
            labelOf: _microphoneLabel,
            onChanged: _selectMicrophone,
          ),
        ),
        const SectionDivider(),
        ListTile(
          leading: const Icon(Icons.volume_up_outlined),
          title: Text(l10n.speakerLabel),
          trailing: _OptionDropdown<SpeakerOption>(
            value: _speaker,
            options: SpeakerOption.values,
            labelOf: _speakerLabel,
            onChanged: _selectSpeaker,
          ),
        ),
      ],
    );
  }
}

class _OptionDropdown<T> extends StatelessWidget {
  const _OptionDropdown({
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onChanged,
  });

  final T value;
  final List<T> options;
  final String Function(T option) labelOf;
  final ValueChanged<T?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButton<T>(
      value: value,
      underline: const SizedBox.shrink(),
      focusColor: Colors.transparent,
      items: [
        for (final option in options)
          DropdownMenuItem<T>(value: option, child: Text(labelOf(option))),
      ],
      onChanged: onChanged,
    );
  }
}
