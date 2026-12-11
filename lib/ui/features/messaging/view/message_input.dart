import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../extension/l10n_context.dart';
import '../../../../utils/widgets/platform.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../../utils/widgets/soft_input_decoration.dart';

class MessageInput extends StatelessWidget {
  const MessageInput({
    super.key,
    required this.controller,
    required this.maxLength,
    required this.onSend,
  });

  static const int minVisibleLines = 1;
  static const int maxVisibleLines = 5;

  final TextEditingController controller;
  final int maxLength;
  final VoidCallback onSend;

  KeyEventResult _onKey(FocusNode _, KeyEvent event) {
    final isPlainEnter =
        event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.enter &&
        !HardwareKeyboard.instance.isShiftPressed;
    if (!isDesktop || !isPlainEnter) return KeyEventResult.ignored;

    if (controller.text.trim().isNotEmpty) onSend();
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
          vertical: AppSpacing.compact,
        ),
        child: Row(
          children: [
            Expanded(
              child: Focus(
                onKeyEvent: _onKey,
                child: TextField(
                  autofocus: isDesktop,
                  controller: controller,
                  maxLength: maxLength,
                  minLines: minVisibleLines,
                  maxLines: maxVisibleLines,
                  keyboardType: TextInputType.multiline,
                  textInputAction: TextInputAction.newline,
                  decoration: softInputDecoration(
                    context,
                    hint: l10n.messageInputHint,
                  ),
                ),
              ),
            ),
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller,
              builder: (context, value, _) => IconButton(
                onPressed: value.text.trim().isEmpty ? null : onSend,
                icon: const Icon(Icons.send_outlined),
                tooltip: l10n.sendMessageTooltip,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
