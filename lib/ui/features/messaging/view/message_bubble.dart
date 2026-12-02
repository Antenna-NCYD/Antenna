import 'package:flutter/material.dart';

import '../../../../domain/models/message.dart';
import '../../../core/themes/app_colors.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message, required this.isMine});

  static const double bottomMargin = 10;

  final Message message;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final textColor = isMine
        ? AppColors.bubbleMineText
        : AppColors.bubbleTheirsText;

    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: bottomMargin),
        padding: const EdgeInsets.all(AppSpacing.compact),
        decoration: BoxDecoration(
          color: isMine ? AppColors.bubbleMine : AppColors.bubbleTheirs,
          borderRadius: BorderRadius.circular(AppSizes.cornerRadius),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.small,
          children: [
            Flexible(
              child: SelectableText(
                message.content,
                style: TextStyle(color: textColor),
              ),
            ),
            if (message.status == MessageStatus.failed)
              const Icon(
                Icons.error_outline,
                size: AppSizes.iconSmall,
                color: AppColors.bubbleMineText,
              ),
          ],
        ),
      ),
    );
  }
}
