import 'package:flutter/material.dart';

import '../constants.dart';
import 'custom_text.dart';

/// Reused by the About tab and the Notification screen.
class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.title,
    required this.info,
    required this.description,
    this.leading,
    this.background = kWhite,
    this.bold = true,
    this.onTap,
  });

  final String title;
  final String info;
  final String description;
  final Widget? leading;
  final Color background;
  final bool bold;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      tileColor: background,
      leading: leading,
      title: CustomText(title,
          weight: bold ? FontWeight.bold : FontWeight.normal),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(info),
          CustomText(description, size: 12, color: kGrey),
        ],
      ),
    );
  }
}
