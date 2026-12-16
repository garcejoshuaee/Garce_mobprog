import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 48,
            backgroundColor: kLightPrimary,
            child: Icon(Icons.person, size: 56, color: kDarkPrimary),
          ),
          SizedBox(height: 12),
          CustomText(kStudentName, size: 18, weight: FontWeight.bold),
          CustomText(kSection, color: kGrey),
        ],
      ),
    );
  }
}
