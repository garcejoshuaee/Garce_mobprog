import 'package:flutter/foundation.dart';

import '../models/newsfeed_post.dart';

class NewsfeedProvider extends ChangeNotifier {
  final List<NewsfeedPost> _posts = [
    const NewsfeedPost(
      id: '1',
      userName: 'Steve Rogers',
      avatarAsset: 'assets/images/avatar_steve.png',
      content: 'I can do this all day! #AvengersAssemble',
      date: '2 hours ago',
      likes: 10,
    ),
    const NewsfeedPost(
      id: '2',
      userName: 'Tony Stark',
      avatarAsset: 'assets/images/avatar_tony.png',
      content: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
      date: 'December 1, 2026',
      likes: 3000,
      imageAsset: 'assets/images/sample_post.png',
    ),
    const NewsfeedPost(
      id: '3',
      userName: 'Natasha Romanoff',
      avatarAsset: 'assets/images/avatar_natasha.png',
      content: 'A quiet day to catch up with everyone.',
      date: 'Yesterday',
      likes: 128,
    ),
  ];

  List<NewsfeedPost> get posts => List.unmodifiable(_posts);

  void likePost(String id) {
    final index = _posts.indexWhere((post) => post.id == id);
    if (index == -1) return;
    _posts[index] = _posts[index].copyWith(likes: _posts[index].likes + 1);
    notifyListeners();
  }
}
