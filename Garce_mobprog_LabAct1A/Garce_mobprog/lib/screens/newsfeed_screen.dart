import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../providers/newsfeed_provider.dart';
import '../widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = context.watch<NewsfeedProvider>().posts;

    return ListView.builder(
      padding: EdgeInsets.only(top: 8.h),
      itemCount: posts.length,
      itemBuilder: (context, index) => NewsfeedCard(post: posts[index]),
    );
  }
}
