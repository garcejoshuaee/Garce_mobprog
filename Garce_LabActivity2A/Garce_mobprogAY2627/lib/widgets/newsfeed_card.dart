import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../models/app_notification.dart';
import '../models/newsfeed_post.dart';
import '../providers/app_provider.dart';
import 'custom_text.dart';

class NewsfeedCard extends StatelessWidget {
  const NewsfeedCard({super.key, required this.post});

  final NewsfeedPost post;

  Future<void> _comment(BuildContext context) async {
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

  Future<void> _share(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(
      ClipboardData(text: '${post.userName}: ${post.content}'),
    );
    messenger.showSnackBar(
      const SnackBar(content: Text('Post copied. Paste it to share.')),
    );
  }

  Widget _action(IconData icon, String label, VoidCallback onPressed) {
    return Expanded(
      child: TextButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 18.r),
        label: FittedBox(child: Text(label)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h);

    return Card(
      color: kWhite,
      margin: EdgeInsets.fromLTRB(8.w, 0, 8.w, 8.h),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(avatarFor(post.userName)),
            ),
            title: CustomText(post.userName, weight: FontWeight.bold),
            subtitle: CustomText(post.date, size: 12, color: kGrey),
          ),
          Padding(padding: padding, child: CustomText(post.content)),
          // Posts without an image build nothing here.
          if (post.imageAsset != null)
            Image(
              image: AssetImage(post.imageAsset!),
              width: double.infinity,
              fit: BoxFit.cover,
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
              _action(Icons.thumb_up_outlined, 'Like',
                  () => context.read<AppProvider>().likePost(post)),
              _action(Icons.mode_comment_outlined, 'Comment',
                  () => _comment(context)),
              _action(Icons.share_outlined, 'Share', () => _share(context)),
            ],
          ),
        ],
      ),
    );
  }
}
