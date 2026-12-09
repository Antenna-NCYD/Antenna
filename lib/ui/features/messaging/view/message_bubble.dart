import 'dart:math';

import 'package:flutter/material.dart';

import '../../../../domain/models/message.dart';
import '../../../core/themes/app_colors.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/themes/surface_colors.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message, required this.isMine});

  final Message message;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final (background, textColor) = isMine
        ? (AppColors.bubbleMine, AppColors.bubbleMineText)
        : (context.softSurface, context.onSoftSurface);

    return LayoutBuilder(
      builder: (context, constraints) => ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: min(
            constraints.maxWidth * AppLayout.bubbleWidthFactor,
            AppLayout.maxBubbleWidth,
          ),
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(AppSizes.cornerRadius),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.compact,
              vertical: AppSpacing.small,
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
                    color: AppColors.bubbleFailed,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
