import 'package:flutter/material.dart';

import 'app_colors.dart';

final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  scaffoldBackgroundColor: Colors.white,
  canvasColor: Colors.white,
  cardColor: Colors.white,
  colorScheme: const ColorScheme.light(
    primary: AppColors.brandPurple,
    onPrimary: Colors.white,
    secondary: AppColors.brandPurple,
    onSecondary: Colors.white,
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
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
    surfaceTintColor: Colors.transparent,
    titleTextStyle: TextStyle(color: Colors.black, fontSize: 18),
    iconTheme: IconThemeData(color: Colors.black87),
  ),
  iconTheme: const IconThemeData(color: Colors.black54),
  listTileTheme: const ListTileThemeData(iconColor: Colors.black54),
  textTheme: const TextTheme().apply(
    bodyColor: Colors.black,
    displayColor: Colors.black,
  ),
  cardTheme: const CardThemeData(
    color: Colors.white,
    surfaceTintColor: Colors.transparent,
  ),
);

final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: AppColors.darkBackground,
  canvasColor: AppColors.darkBackground,
  cardColor: AppColors.darkCard,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.brandPurple,
    onPrimary: AppColors.darkBackground,
    secondary: AppColors.brandPurple,
    onSecondary: AppColors.darkBackground,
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
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.darkCard,
    foregroundColor: Colors.white,
    surfaceTintColor: Colors.transparent,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
    iconTheme: IconThemeData(color: Colors.white),
  ),
  iconTheme: const IconThemeData(color: Colors.white70),
  listTileTheme: const ListTileThemeData(iconColor: Colors.white70),
  textTheme: const TextTheme().apply(
    bodyColor: Colors.white,
    displayColor: Colors.white,
  ),
  cardTheme: const CardThemeData(
    color: AppColors.darkCard,
    surfaceTintColor: Colors.transparent,
  ),
);
