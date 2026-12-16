import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.forum_outlined, size: 64, color: kSecondary),
          CustomText('No messages yet', size: 18),
        ],
      ),
    );
  }
}
