import 'package:flutter/material.dart';

class InitialAvatar extends StatelessWidget {
  const InitialAvatar({super.key, required this.name, this.radius});

  static const String emptyNameInitial = '?';

  final String name;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    final trimmed = name.trim();
    final initial = trimmed.isEmpty
        ? emptyNameInitial
        : trimmed.characters.first.toUpperCase();

    return CircleAvatar(radius: radius, child: Text(initial));
  }
}
