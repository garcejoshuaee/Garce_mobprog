class NewsfeedPost {
  const NewsfeedPost({
    required this.id,
    required this.userName,
    required this.avatarAsset,
    required this.content,
    required this.date,
    required this.likes,
    this.imageAsset,
  });

  final String id;
  final String userName;
  final String avatarAsset;
  final String content;
  final String date;
  final int likes;

  /// Null means the post has no image.
  final String? imageAsset;

  NewsfeedPost copyWith({int? likes}) {
    return NewsfeedPost(
      id: id,
      userName: userName,
      avatarAsset: avatarAsset,
      content: content,
      date: date,
      likes: likes ?? this.likes,
      imageAsset: imageAsset,
    );
  }
}
