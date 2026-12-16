import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../models/app_notification.dart';
import '../providers/app_provider.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const _icons = {
    NotificationType.like: Icons.thumb_up,
    NotificationType.comment: Icons.mode_comment,
    NotificationType.follow: Icons.person_add,
    NotificationType.mention: Icons.alternate_email,
  };

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final items = provider.notifications;

    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed:
                provider.unreadCount == 0 ? null : provider.markAllAsRead,
            child: const Text('Mark all as read'),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return CustomInfo(
                title: item.userName,
                info: item.message,
                description: item.time,
                bold: !item.isRead,
                background: item.isRead ? kWhite : kLightPrimary,
                onTap: () => provider.markAsRead(item),
                leading: Badge(
                  alignment: Alignment.bottomRight,
                  backgroundColor: kDarkPrimary,
                  label: Icon(_icons[item.type], size: 10, color: kWhite),
                  child: AppAvatar(item.image),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
