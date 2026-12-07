import 'package:flutter/material.dart';

import '../../../core/themes/app_sizes.dart';

class CallButton extends StatelessWidget {
  const CallButton({
    super.key,
    required this.icon,
    required this.color,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final Color color;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      onPressed: onPressed,
      icon: Icon(icon),
      iconSize: AppSizes.iconCallButton,
      tooltip: tooltip,
      style: IconButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.all(AppSizes.callButtonPadding),
      ),
    );
  }
}
