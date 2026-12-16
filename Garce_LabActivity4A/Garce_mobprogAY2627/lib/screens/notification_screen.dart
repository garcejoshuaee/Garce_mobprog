import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../models/app_notification.dart';
import '../providers/app_provider.dart';
import '../widgets/custom_info.dart';
import 'detail_screen.dart';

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
              final post = provider.postFor(item);
              return CustomInfo(
                name: item.userName,
                post: item.message,
                date: item.time,
                avatarImage: item.image,
                icon: _icons[item.type],
                imageUrl: post?.image,
                bold: !item.isRead,
                background: item.isRead ? kWhite : kLightPrimary,
                onTap: () {
                  provider.markAsRead(item);
                  if (post != null) {
                    openPost(context, post, avatarFor(post.userName));
                  }
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
