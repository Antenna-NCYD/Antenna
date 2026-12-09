import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';

import '../../../utils/widgets/platform.dart';
import 'app_colors.dart';
import 'app_sizes.dart';
import 'instant_page_transitions.dart';
import 'surface_colors.dart';

const PageTransitionsTheme _pageTransitions = PageTransitionsTheme(
  builders: {
    TargetPlatform.android: CupertinoPageTransitionsBuilder(),
    TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
    TargetPlatform.windows: InstantPageTransitionsBuilder(),
    TargetPlatform.linux: InstantPageTransitionsBuilder(),
    TargetPlatform.macOS: InstantPageTransitionsBuilder(),
  },
);

const RoundedRectangleBorder _roundedShape = RoundedRectangleBorder(
  borderRadius: BorderRadius.all(Radius.circular(AppSizes.cornerRadius)),
);

ThemeData _buildTheme(ColorScheme scheme) {
  return ThemeData(
    useMaterial3: true,
    brightness: scheme.brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    canvasColor: scheme.surface,
    cardColor: scheme.surfaceContainer,
    pageTransitionsTheme: _pageTransitions,
    splashFactory: isDesktop ? NoSplash.splashFactory : null,
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surfaceContainer,
      foregroundColor: scheme.onSurface,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: TextStyle(
        color: scheme.onSurface,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: IconThemeData(color: scheme.onSurface),
    ),
    iconTheme: IconThemeData(color: scheme.onSurfaceVariant),
    listTileTheme: ListTileThemeData(iconColor: scheme.onSurfaceVariant),
    textTheme: const TextTheme().apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    ),
    cardTheme: CardThemeData(
      color: scheme.softSurface,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
    dividerTheme: DividerThemeData(color: scheme.selectionSurface),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      width: isDesktop ? AppLayout.snackBarWidth : null,
      elevation: 0,
      shape: _roundedShape,
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: scheme.surfaceContainer,
      surfaceTintColor: Colors.transparent,
      elevation: AppSizes.menuElevation,
      shape: _roundedShape,
    ),
    chipTheme: ChipThemeData(
      side: BorderSide.none,
      backgroundColor: scheme.softSurface,
      shape: const StadiumBorder(),
    ),
  );
}

final ThemeData lightTheme = _buildTheme(
  const ColorScheme.light(
    primary: AppColors.brandPurple,
    onPrimary: Colors.white,
    secondary: AppColors.brandPurple,
    onSecondary: Colors.white,
    secondaryContainer: AppColors.brandPurpleContainerLight,
    onSecondaryContainer: AppColors.onBrandPurpleContainerLight,
    surface: Colors.white,
    onSurface: Colors.black,
    onSurfaceVariant: Colors.black54,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Colors.white,
    surfaceContainer: Colors.white,
    surfaceContainerHigh: Colors.white,
    surfaceContainerHighest: Colors.white,
    outline: Colors.black38,
  ),
);

final ThemeData darkTheme = _buildTheme(
  const ColorScheme.dark(
    primary: AppColors.brandPurple,
    onPrimary: Colors.white,
    secondary: AppColors.brandPurple,
    onSecondary: Colors.white,
    secondaryContainer: AppColors.brandPurpleContainerDark,
    onSecondaryContainer: AppColors.onBrandPurpleContainerDark,
    surface: AppColors.darkBackground,
    onSurface: Colors.white,
    onSurfaceVariant: Colors.white70,
    surfaceContainerLowest: AppColors.darkBackground,
    surfaceContainerLow: AppColors.darkCard,
    surfaceContainer: AppColors.darkCard,
    surfaceContainerHigh: AppColors.darkCard,
    surfaceContainerHighest: AppColors.darkCard,
    outline: Colors.white24,
  ),
);
