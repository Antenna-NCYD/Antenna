import 'package:flutter/material.dart';

class StartupLoading extends StatelessWidget {
  const StartupLoading({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF1E1E1E)
          : const Color(0xFFFDFBFF),
      body: const Center(
        child: Image(
          image: AssetImage('assets/brand/logo_horizontal.png'),
          width: 260,
        ),
      ),
    );
  }
}
