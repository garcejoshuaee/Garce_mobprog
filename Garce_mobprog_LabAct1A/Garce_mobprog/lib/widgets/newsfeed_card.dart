import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../constant.dart';
import '../models/newsfeed_post.dart';
import '../providers/newsfeed_provider.dart';
import 'custom_text.dart';

class NewsfeedCard extends StatelessWidget {
  const NewsfeedCard({super.key, required this.post});

  final NewsfeedPost post;

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h);

    return Card(
      color: Colors.white,
      margin: EdgeInsets.only(bottom: 8.h),
      shape: const RoundedRectangleBorder(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
            leading: CircleAvatar(
              radius: 20.r,
              backgroundImage: AssetImage(post.avatarAsset),
            ),
            title: CustomText(post.userName, size: 15, weight: FontWeight.bold),
            subtitle: CustomText(post.date, size: 12, color: kMutedColor),
          ),
          Padding(padding: padding, child: CustomText(post.content)),
          // The image is built only when the post has one.
          if (post.imageAsset != null)
            Image(
              image: AssetImage(post.imageAsset!),
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          Padding(
            padding: padding,
            child: CustomText('${post.likes} likes', color: kMutedColor),
          ),
          const Divider(height: 1),
          Row(
            children: [
              PostActionButton(
                icon: Icons.thumb_up_outlined,
                label: 'Like',
                onPressed: () =>
                    context.read<NewsfeedProvider>().likePost(post.id),
              ),
              PostActionButton(
                icon: Icons.mode_comment_outlined,
                label: 'Comment',
                onPressed: () =>
                    _showMessage(context, 'Comments are not available yet.'),
              ),
              PostActionButton(
                icon: Icons.share_outlined,
                label: 'Share',
                onPressed: () =>
                    _showMessage(context, 'Sharing is not available yet.'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Reusable button for the Like, Comment, and Share actions.
class PostActionButton extends StatelessWidget {
  const PostActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextButton.icon(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: kMutedColor,
          padding: EdgeInsets.symmetric(horizontal: 4.w),
        ),
        icon: Icon(icon, size: 18.r),
        label: FittedBox(fit: BoxFit.scaleDown, child: CustomText(label, size: 13)),
      ),
    );
  }
}
