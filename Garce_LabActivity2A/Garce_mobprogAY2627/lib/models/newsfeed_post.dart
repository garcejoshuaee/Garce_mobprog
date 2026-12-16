class NewsfeedPost {
  NewsfeedPost({
    required this.userName,
    required this.content,
    required this.date,
    required this.likes,
    this.imageAsset,
  });

  final String userName;
  final String content;
  final String date;
  int likes;
  final String? imageAsset;
  final List<String> comments = [];
}
