import 'package:flutter/foundation.dart';

import '../models/app_notification.dart';
import '../models/newsfeed_post.dart';

class AppProvider extends ChangeNotifier {
  int _tabIndex = 0;
  int get tabIndex => _tabIndex;

  void setTab(int index) {
    _tabIndex = index;
    notifyListeners();
  }

  final List<NewsfeedPost> posts = [
    for (final p in const [
      ('Steve Rogers', 'I can do this all day! #AvengersAssemble', '2 hours ago', 10, null),
      ('Tony Stark', 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist', 'December 1, 2026, 9:00 AM', 3000, 'city'),
      ('Natasha Romanoff', 'A quiet day to catch up with everyone.', 'Yesterday, 6:15 PM', 128, null),
      ('Peter Parker', 'Took this on the way home from class.', 'December 14, 2026, 5:40 PM', 245, 'hills'),
      ('Bruce Banner', 'Deep breaths and a good cup of tea.', 'December 13, 2026, 8:05 AM', 87, null),
      ('Wanda Maximoff', 'Morning by the sea.', 'December 12, 2026, 7:30 AM', 512, 'sea'),
      ('Clint Barton', 'Family weekend. Phone off after this!', 'December 11, 2026, 4:20 PM', 64, null),
      ('Shuri', 'New project is finally working.', 'December 10, 2026, 11:45 PM', 930, 'night'),
      ('Sam Wilson', 'Who is up for a morning run?', 'December 9, 2026, 6:00 AM', 176, 'https://picsum.photos/seed/run/960/540'),
      ('Pepper Potts', 'Schedules done. Time for a break.', 'December 8, 2026, 3:10 PM', 301, null),
      ('Joshua Alexis L. Garce', 'Learning Flutter widgets for our lab activity.', 'December 15, 2026, 8:00 PM', 42, 'night'),
      ('Joshua Alexis L. Garce', 'Boxing practice, then some gaming.', 'December 7, 2026, 7:00 PM', 27, null),
    ])
      NewsfeedPost(
        userName: p.$1,
        content: p.$2,
        date: p.$3,
        likes: p.$4,
        image: p.$5 == null
            ? null
            : p.$5!.startsWith('http')
                ? p.$5
                : 'assets/images/post_${p.$5}.png',
      ),
  ];

  static const _messages = {
    NotificationType.like: 'liked your post.',
    NotificationType.comment: 'commented on your post.',
    NotificationType.follow: 'started following you.',
    NotificationType.mention: 'mentioned you in a comment.',
  };

  final List<AppNotification> notifications = [
    for (final (i, n) in const [
      ('Steve Rogers', NotificationType.like, '2 minutes ago', null),
      ('Tony Stark', NotificationType.comment, '5 minutes ago', 'commented on your photo.'),
      ('Natasha Romanoff', NotificationType.follow, '12 minutes ago', null),
      ('Peter Parker', NotificationType.mention, '20 minutes ago', null),
      ('Bruce Banner', NotificationType.like, '35 minutes ago', null),
      ('Wanda Maximoff', NotificationType.comment, '48 minutes ago', null),
      ('Clint Barton', NotificationType.follow, '1 hour ago', null),
      ('Thor', NotificationType.like, '1 hour ago', 'liked your photo.'),
      ('Loki', NotificationType.mention, '2 hours ago', null),
      ('Sam Wilson', NotificationType.like, '3 hours ago', null),
      ('Bucky Barnes', NotificationType.comment, '4 hours ago', 'commented on your photo.'),
      ('Pepper Potts', NotificationType.follow, '5 hours ago', null),
      ('Stephen Strange', NotificationType.like, '8 hours ago', null),
      ('Carol Danvers', NotificationType.mention, 'Yesterday', 'mentioned you.'),
      ('Scott Lang', NotificationType.comment, 'Yesterday', null),
      ('Hope van Dyne', NotificationType.like, 'Yesterday', 'liked your photo.'),
      ('Vision', NotificationType.follow, '2 days ago', null),
      ('Shuri', NotificationType.comment, '2 days ago', null),
      ("T'Challa", NotificationType.like, '3 days ago', 'liked your photo.'),
      ('Peter Quill', NotificationType.mention, '4 days ago', null),
    ].indexed)
      AppNotification(
        userName: n.$1,
        type: n.$2,
        time: n.$3,
        message: n.$4 ?? _messages[n.$2]!,
        isRead: i >= 6,
        avatar: const {
          'Loki': '',
          'Vision': 'https://picsum.photos/seed/vision/200',
        }[n.$1],
      ),
  ];

  bool _isFollowing = false;
  bool get isFollowing => _isFollowing;
  int get followers => _isFollowing ? 251 : 250;

  void toggleFollow() {
    _isFollowing = !_isFollowing;
    notifyListeners();
  }

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  void toggleLike(NewsfeedPost post) {
    post.isLiked = !post.isLiked;
    post.likes += post.isLiked ? 1 : -1;
    notifyListeners();
  }

  /// The post a like or comment notification is about, if any.
  NewsfeedPost? postFor(AppNotification item) {
    if (item.type != NotificationType.like &&
        item.type != NotificationType.comment) {
      return null;
    }
    final wantsPhoto = item.message.contains('photo');
    return posts.firstWhere((post) =>
        post.userName == 'Joshua Alexis L. Garce' &&
        (post.image != null) == wantsPhoto);
  }

  void addComment(NewsfeedPost post, String text) {
    if (text.trim().isEmpty) return;
    post.comments.add(text.trim());
    notifyListeners();
  }

  void markAsRead(AppNotification item) {
    item.isRead = true;
    notifyListeners();
  }

  void markAllAsRead() {
    for (final item in notifications) {
      item.isRead = true;
    }
    notifyListeners();
  }
}
