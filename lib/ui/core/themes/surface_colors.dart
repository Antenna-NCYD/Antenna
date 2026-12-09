import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Colors the Material color scheme has no slot for.
extension SurfaceColors on ColorScheme {
  bool get _isDark => brightness == Brightness.dark;

  Color get softSurface =>
      _isDark ? AppColors.softSurfaceDark : AppColors.softSurfaceLight;

  Color get onSoftSurface =>
      _isDark ? AppColors.onSoftSurfaceDark : AppColors.onSoftSurfaceLight;

  Color get selectionSurface =>
      _isDark ? AppColors.selectionDark : AppColors.selectionLight;
}

extension ContextSurfaceColors on BuildContext {
  Color get softSurface => Theme.of(this).colorScheme.softSurface;
  Color get onSoftSurface => Theme.of(this).colorScheme.onSoftSurface;
  Color get selectionSurface => Theme.of(this).colorScheme.selectionSurface;
}
