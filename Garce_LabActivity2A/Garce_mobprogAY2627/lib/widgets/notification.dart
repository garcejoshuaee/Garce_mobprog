import 'package:flutter/material.dart';

import '../constants.dart';
import '../models/app_notification.dart';
import 'custom_text.dart';

class NotificationTile extends StatelessWidget {
  const NotificationTile({super.key, required this.item, required this.onTap});

  final AppNotification item;
  final VoidCallback onTap;

  IconData get _icon => switch (item.type) {
        NotificationType.like => Icons.thumb_up,
        NotificationType.comment => Icons.mode_comment,
        NotificationType.follow => Icons.person_add,
        NotificationType.mention => Icons.alternate_email,
      };

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      tileColor: item.isRead ? kWhite : kLightPrimary,
      leading: Stack(
        clipBehavior: Clip.none,
        children: [
          CircleAvatar(
            backgroundImage: AssetImage(avatarFor(item.userName)),
          ),
          Positioned(
            right: -4,
            bottom: -4,
            child: CircleAvatar(
              radius: 10,
              backgroundColor: kDarkPrimary,
              child: Icon(_icon, size: 12, color: kWhite),
            ),
          ),
        ],
      ),
      title: CustomText(
        '${item.userName} ${item.message}',
        weight: item.isRead ? FontWeight.normal : FontWeight.bold,
      ),
      subtitle: CustomText(item.time, size: 12, color: kGrey),
    );
  }
}
