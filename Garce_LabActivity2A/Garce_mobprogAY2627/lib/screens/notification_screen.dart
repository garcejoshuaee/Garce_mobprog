import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import '../widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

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
            itemBuilder: (context, index) => NotificationTile(
              item: items[index],
              onTap: () => provider.markAsRead(items[index]),
            ),
          ),
        ),
      ],
    );
  }
}
