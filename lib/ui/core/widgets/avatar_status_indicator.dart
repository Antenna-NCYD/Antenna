import 'package:flutter/material.dart';

import '../themes/app_sizes.dart';
import 'default_avatar.dart';

class AvatarStatusIndicator extends StatelessWidget {
  const AvatarStatusIndicator({
    super.key,
    required this.name,
    required this.id,
    required this.statusColor,
    this.ringColor,
  });

  final String name;
  final String id;
  final Color statusColor;
  final Color? ringColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        DefaultAvatar(name: name, id: id),
        Positioned(
          right: -AppSizes.statusDotBorder,
          bottom: -AppSizes.statusDotBorder,
          child: Container(
            width: AppSizes.statusDot,
            height: AppSizes.statusDot,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: statusColor,
              border: Border.all(
                color: ringColor ?? Theme.of(context).scaffoldBackgroundColor,
                width: AppSizes.statusDotBorder,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
