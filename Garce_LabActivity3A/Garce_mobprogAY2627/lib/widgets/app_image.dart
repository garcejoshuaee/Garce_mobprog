import 'package:flutter/material.dart';

import '../constants.dart';

/// Shows an asset or network image, with a placeholder for empty or bad values.
class AppImage extends StatelessWidget {
  const AppImage(this.source,
      {super.key, this.width, this.height, this.icon = Icons.image});

  final String? source;
  final double? width;
  final double? height;
  final IconData icon;

  Widget _fallback() => Container(
        width: width,
        height: height ?? 160,
        color: kLightPrimary,
        child: Icon(icon, color: kPrimary),
      );

  @override
  Widget build(BuildContext context) {
    final path = source?.trim() ?? '';
    if (path.isEmpty) return _fallback();

    if (path.startsWith('http://') || path.startsWith('https://')) {
      return Image.network(path,
          width: width,
          height: height,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => _fallback());
    }
    return Image.asset(path,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _fallback());
  }
}

class AppAvatar extends StatelessWidget {
  const AppAvatar(this.source, {super.key, this.radius = 20});

  final String? source;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: AppImage(source,
          width: radius * 2, height: radius * 2, icon: Icons.person),
    );
  }
}
