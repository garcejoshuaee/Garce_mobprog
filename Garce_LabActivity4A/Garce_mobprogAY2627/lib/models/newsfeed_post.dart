class NewsfeedPost {
  NewsfeedPost({
    required this.userName,
    required this.content,
    required this.date,
    required this.likes,
    this.image,
  });

  final String userName;
  final String content;
  final String date;
  int likes;
  bool isLiked = false;
  final String? image;
  final List<String> comments = [];
}
