import 'package:flutter/material.dart';

import '../constant.dart';
import '../widgets/custom_text.dart';
import 'newsfeed_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const CustomText(
            kAppTitle,
            size: 24,
            weight: FontWeight.bold,
            color: kPrimaryColor,
          ),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Newsfeed'),
              Tab(icon: Icon(Icons.person), text: 'About'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            NewsfeedScreen(),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomText(kStudentName, size: 18, weight: FontWeight.bold),
                  CustomText(kSection),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
