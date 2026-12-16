import 'package:flutter/material.dart';

import '../constants.dart';
import 'app_image.dart';
import 'custom_text.dart';

/// Reused by the About tab, Notification screen, and Detail screen.
class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    this.post = '',
    this.description = '',
    this.avatarImage,
    this.icon,
    this.date,
    this.numOfLikes,
    this.atProfiles = false,
    this.imageUrl,
    this.background = kWhite,
    this.bold = true,
    this.onTap,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarImage;
  final IconData? icon;
  final String? date;
  final int? numOfLikes;
  final bool atProfiles; // true on the Profile screen: shown as a card
  final String? imageUrl; // small preview on the right
  final Color background;
  final bool bold;
  final VoidCallback? onTap;

  Widget? _leading() {
    if (avatarImage == null) {
      return icon == null ? null : Icon(icon, color: kPrimary);
    }
    final avatar = AppAvatar(avatarImage);
    if (icon == null) return avatar;
    return Badge(
      alignment: Alignment.bottomRight,
      backgroundColor: kDarkPrimary,
      label: Icon(icon, size: 10, color: kWhite),
      child: avatar,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tile = ListTile(
      onTap: onTap,
      tileColor: background,
      leading: _leading(),
      title: CustomText(name,
          weight: bold ? FontWeight.bold : FontWeight.normal),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (post.isNotEmpty) CustomText(post),
          if (description.isNotEmpty)
            CustomText(description, size: 12, color: kGrey),
          if (date != null) CustomText(date!, size: 12, color: kGrey),
          if (numOfLikes != null)
            CustomText('$numOfLikes Likes', size: 12, color: kGrey),
        ],
      ),
      trailing: imageUrl?.isNotEmpty ?? false
          ? AppImage(imageUrl, width: 48, height: 48)
          : null,
    );
    return atProfiles
        ? Card(clipBehavior: Clip.antiAlias, child: tile)
        : tile;
  }
}
