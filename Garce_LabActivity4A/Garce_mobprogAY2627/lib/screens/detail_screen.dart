import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../models/newsfeed_post.dart';
import '../providers/app_provider.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
    this.post,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  /// The shared post, so likes stay the same on every screen.
  final NewsfeedPost? post;

  @override
  Widget build(BuildContext context) {
    context.watch<AppProvider>();
    final item = post;
    final likes = item?.likes ?? numOfLikes;
    final liked = item?.isLiked ?? false;

    return Scaffold(
      appBar: AppBar(title: Text(userName)),
      body: ListView(
        children: [
          if (imageUrl.isNotEmpty)
            AspectRatio(aspectRatio: 16 / 9, child: AppImage(imageUrl)),
          CustomInfo(
            name: userName,
            date: date,
            avatarImage: profileImageUrl,
          ),
          Container(
            color: kWhite,
            padding: EdgeInsets.all(16.r),
            child: CustomText(postContent, size: 16),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: CustomText('$likes Likes', weight: FontWeight.bold),
          ),
          if (item != null) ...[
            Row(
              children: [
                PostAction(
                  icon: liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  label: liked ? 'Liked' : 'Like',
                  selected: liked,
                  onPressed: () =>
                      context.read<AppProvider>().toggleLike(item),
                ),
                PostAction(
                  icon: Icons.mode_comment_outlined,
                  label: 'Comment',
                  onPressed: () => commentOnPost(context, item),
                ),
                PostAction(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onPressed: () => sharePost(context, item),
                ),
              ],
            ),
            for (final comment in item.comments)
              ListTile(
                leading: const Icon(Icons.mode_comment, color: kSecondary),
                title: CustomText(comment),
              ),
          ],
        ],
      ),
    );
  }
}

/// Opens the DetailScreen with the selected post's own data.
void openPost(BuildContext context, NewsfeedPost post, String avatar) {
  Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (_) => DetailScreen(
        userName: post.userName,
        postContent: post.content,
        date: post.date,
        numOfLikes: post.likes,
        imageUrl: post.image ?? '',
        profileImageUrl: avatar,
        post: post,
      ),
    ),
  );
}
