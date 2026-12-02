import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTextStyles {
  static const TextStyle callUsername = TextStyle(
    color: Colors.white,
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle callStatus = TextStyle(
    color: AppColors.callStatusText,
    fontSize: 16,
  );
}
