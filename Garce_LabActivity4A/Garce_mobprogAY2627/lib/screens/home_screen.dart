import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../providers/app_provider.dart';
import '../widgets/custom_text.dart';
import 'messages_screen.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';

/// Holds the AppBar, the BottomNavigationBar, and the five tabs.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _titles = [
    'Home',
    'Newsfeed',
    'Notifications',
    'Messages',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return Scaffold(
      appBar: AppBar(title: Text(_titles[provider.tabIndex])),
      body: IndexedStack(
        index: provider.tabIndex,
        children: const [
          _HomeTab(),
          NewsfeedScreen(),
          NotificationScreen(),
          MessagesScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: kWhite,
        selectedItemColor: kPrimary,
        unselectedItemColor: kGrey,
        currentIndex: provider.tabIndex,
        onTap: provider.setTab,
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          const BottomNavigationBarItem(
              icon: Icon(Icons.dynamic_feed), label: 'Newsfeed'),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: provider.unreadCount > 0,
              label: Text('${provider.unreadCount}'),
              child: const Icon(Icons.notifications),
            ),
            label: 'Notifications',
          ),
          const BottomNavigationBarItem(
              icon: Icon(Icons.message), label: 'Messages'),
          const BottomNavigationBarItem(
              icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const CustomText('Welcome to $kAppName',
            size: 22, weight: FontWeight.bold, color: kDarkPrimary),
        const SizedBox(height: 12),
        Card(
          color: kWhite,
          child: ListTile(
            leading: const Icon(Icons.dynamic_feed, color: kPrimary),
            title: CustomText('${provider.posts.length} posts in your feed'),
            onTap: () => provider.setTab(1),
          ),
        ),
        Card(
          color: kWhite,
          child: ListTile(
            leading: const Icon(Icons.notifications, color: kPrimary),
            title: CustomText('${provider.unreadCount} unread notifications'),
            onTap: () => provider.setTab(2),
          ),
        ),
      ],
    );
  }
}
