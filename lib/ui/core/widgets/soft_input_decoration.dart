import 'package:flutter/material.dart';

import '../themes/app_sizes.dart';
import '../themes/app_spacing.dart';
import '../themes/surface_colors.dart';

final InputBorder _borderless = OutlineInputBorder(
  borderRadius: BorderRadius.circular(AppSizes.inputRadius),
  borderSide: BorderSide.none,
);

InputDecoration softInputDecoration(
  BuildContext context, {
  required String hint,
  IconData? icon,
}) {
  return InputDecoration(
    hintText: hint,
    isDense: true,
    counterText: '',
    prefixIcon: icon == null ? null : Icon(icon, size: AppSizes.iconMedium),
    filled: true,
    fillColor: context.softSurface,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.medium,
      vertical: AppSpacing.compact,
    ),
    border: _borderless,
    enabledBorder: _borderless,
    focusedBorder: _borderless,
  );
}
