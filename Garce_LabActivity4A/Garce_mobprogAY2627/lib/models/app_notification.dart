enum NotificationType { like, comment, follow, mention }

class AppNotification {
  AppNotification({
    required this.userName,
    required this.message,
    required this.time,
    required this.type,
    this.isRead = false,
    this.avatar,
  });

  final String userName;
  final String message;
  final String time;
  final NotificationType type;
  bool isRead;
  final String? avatar;

  String get image => avatar ?? avatarFor(userName);
}

/// Builds the avatar path from a name, e.g. "Tony Stark" -> tony_stark.png.
String avatarFor(String name) {
  final file = name.toLowerCase().replaceAll("'", '').replaceAll(' ', '_');
  return 'assets/images/$file.png';
}
