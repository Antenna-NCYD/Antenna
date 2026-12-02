import 'package:flutter/material.dart';

import '../core/themes/app_assets.dart';
import '../core/themes/app_colors.dart';
import '../core/themes/app_sizes.dart';

class StartupLoading extends StatelessWidget {
  const StartupLoading({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark
          ? AppColors.startupBackgroundDark
          : AppColors.startupBackgroundLight,
      body: const Center(
        child: Image(
          image: AssetImage(AppAssets.logoHorizontal),
          width: AppSizes.logoWidth,
        ),
      ),
    );
  }
}
