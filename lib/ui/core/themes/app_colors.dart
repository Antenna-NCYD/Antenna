import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color brandPurple = Color(0xFF6750A4);
  static const Color brandPurpleContainerLight = Color(0xFFEADDFF);
  static const Color onBrandPurpleContainerLight = Color(0xFF21005D);
  static const Color brandPurpleContainerDark = Color(0xFF4F378B);
  static const Color onBrandPurpleContainerDark = Color(0xFFEADDFF);
  static const Color selectionLight = Color(0xFFDEDEDE);
  static const Color selectionDark = Color(0xFF3A3A3A);
  static const Color softSurfaceLight = Color(0xFFEEEEEE);
  static const Color softSurfaceDark = Color(0xFF2C2C2C);
  static const Color onSoftSurfaceLight = Color(0xFF1C1C1C);
  static const Color onSoftSurfaceDark = Colors.white;
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkCard = Color(0xFF1E1E1E);

  static const Color startupBackgroundDark = Color(0xFF1E1E1E);
  static const Color startupBackgroundLight = Color(0xFFFDFBFF);

  static const Color callBackground = Color(0xFF201C2B);
  static const Color callAvatarBackground = Color(0xFFE5E1FF);
  static const Color callAvatarIcon = Color(0xFF5149D9);
  static const Color callStatusText = Color(0xFFCCC8D8);
  static const Color callAccept = Colors.green;
  static const Color callEnd = Color(0xFFD94F5F);

  static const Color bubbleMine = brandPurple;
  static const Color bubbleMineText = Colors.white;
  static const Color bubbleFailed = Color(0xFFD94F5F);

  static const Color avatarText = Colors.white;

  static const Color navIcon = brandPurple;

  /// Every color keeps white text above a 4.5 contrast ratio.
  static const List<Color> avatarPalette = [
    Color(0xFFC62828),
    Color(0xFFAD1457),
    Color(0xFF6A1B9A),
    Color(0xFF4527A0),
    Color(0xFF283593),
    Color(0xFF1565C0),
    Color(0xFF00695C),
    Color(0xFF2E7D32),
    Color(0xFFBF360C),
    Color(0xFF4E342E),
    Color(0xFF37474F),
  ];

  static const Color destructive = Colors.red;
  static const Color onDestructive = Colors.white;
}
