import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../models/app_notification.dart';
import '../models/newsfeed_post.dart';
import '../providers/app_provider.dart';
import '../screens/detail_screen.dart';
import 'app_image.dart';
import 'custom_text.dart';

Future<void> commentOnPost(BuildContext context, NewsfeedPost post) async {
  final provider = context.read<AppProvider>();
  var draft = '';
  final text = await showDialog<String>(
    context: context,
    builder: (dialog) => AlertDialog(
      title: const Text('Comments'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final comment in post.comments) Text('• $comment'),
            TextField(
              decoration: const InputDecoration(hintText: 'Write a comment'),
              onChanged: (value) => draft = value,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialog),
          child: const Text('Close'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(dialog, draft),
          child: const Text('Post'),
        ),
      ],
    ),
  );
  if (text != null) provider.addComment(post, text);
}

Future<void> sharePost(BuildContext context, NewsfeedPost post) async {
  final messenger = ScaffoldMessenger.of(context);
  await Clipboard.setData(
    ClipboardData(text: '${post.userName}: ${post.content}'),
  );
  messenger.showSnackBar(
    const SnackBar(content: Text('Post copied. Paste it to share.')),
  );
}

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post});

  final NewsfeedPost post;

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h);

    return Card(
      color: kWhite,
      margin: EdgeInsets.fromLTRB(8.w, 0, 8.w, 8.h),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => openPost(context, post, avatarFor(post.userName)),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: AppAvatar(avatarFor(post.userName)),
            title: CustomText(post.userName, weight: FontWeight.bold),
            subtitle: CustomText(post.date, size: 12, color: kGrey),
          ),
          Padding(padding: padding, child: CustomText(post.content)),
          // Posts without an image build nothing here.
          if (post.image?.isNotEmpty ?? false)
            AspectRatio(
              aspectRatio: 16 / 9,
              child: AppImage(post.image),
            ),
          Padding(
            padding: padding,
            child: CustomText(
              '${post.likes} likes · ${post.comments.length} comments',
              size: 12,
              color: kGrey,
            ),
          ),
          const Divider(height: 1, color: kLightPrimary),
          Row(
            children: [
              PostAction(
                icon: post.isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                label: post.isLiked ? 'Liked' : 'Like',
                selected: post.isLiked,
                onPressed: () => context.read<AppProvider>().toggleLike(post),
              ),
              PostAction(
                icon: Icons.mode_comment_outlined,
                label: 'Comment',
                onPressed: () => commentOnPost(context, post),
              ),
              PostAction(
                icon: Icons.share_outlined,
                label: 'Share',
                onPressed: () => sharePost(context, post),
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}

/// Reusable Like, Comment, and Share button.
class PostAction extends StatelessWidget {
  const PostAction({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextButton.icon(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: selected ? kLightPrimary : null,
        ),
        icon: Icon(icon, size: 18.r),
        label: FittedBox(child: Text(label)),
      ),
    );
  }
}
