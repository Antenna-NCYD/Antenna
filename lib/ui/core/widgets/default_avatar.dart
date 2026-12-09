import 'package:flutter/material.dart';

import '../themes/app_colors.dart';
import '../themes/app_sizes.dart';

/// A circle with the first letter of the peer's name.
///
/// The color comes from the peerid, not from the peer's name: a person keeps the same color
/// on every screen and when their name changes.
class DefaultAvatar extends StatelessWidget {
  const DefaultAvatar({
    super.key,
    required this.name,
    required this.id,
    this.radius,
  });

  static const String emptyNameInitial = '?';
  static const double letterScale = 0.8;

  final String name;
  final String id;
  final double? radius;

  Color get _background {
    final index = id.codeUnits.fold(
      0,
      (total, unit) => (total * 31 + unit) % AppColors.avatarPalette.length,
    );
    return AppColors.avatarPalette[index];
  }

  @override
  Widget build(BuildContext context) {
    final trimmed = name.trim();
    final initial = trimmed.isEmpty
        ? emptyNameInitial
        : trimmed.characters.first.toUpperCase();
    final size = radius ?? AppSizes.avatarDefault;

    return CircleAvatar(
      radius: size,
      backgroundColor: _background,
      foregroundColor: AppColors.avatarText,
      child: Text(
        initial,
        style: TextStyle(
          fontSize: size * letterScale,
          height: 1,
          leadingDistribution: TextLeadingDistribution.even,
        ),
        textHeightBehavior: const TextHeightBehavior(
          applyHeightToFirstAscent: false,
          applyHeightToLastDescent: false,
        ),
      ),
    );
  }
}
