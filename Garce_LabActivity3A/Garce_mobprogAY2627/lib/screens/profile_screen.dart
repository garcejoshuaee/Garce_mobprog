import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../providers/app_provider.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final myPosts =
        provider.posts.where((p) => p.userName == kStudentName).toList();

    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          SliverToBoxAdapter(child: _header(provider)),
        ],
        body: TabBarView(
          children: [
            ListView.builder(
              padding: const EdgeInsets.only(top: 8),
              itemCount: myPosts.length,
              itemBuilder: (context, i) => PostCard(post: myPosts[i]),
            ),
            _about(),
            LayoutBuilder(
              builder: (context, size) => GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: size.maxWidth >= 500 ? 3 : 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: kPhotos.length,
                itemBuilder: (context, i) => AppImage(kPhotos[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(AppProvider provider) {
    return ColoredBox(
      color: kWhite,
      child: Column(
        children: [
          const SizedBox(
            height: 200,
            child: Stack(
              children: [
                AppImage('assets/images/post_hills.png',
                    width: double.infinity, height: 150),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: kWhite,
                    child: AppAvatar(kMyAvatar, radius: 46),
                  ),
                ),
              ],
            ),
          ),
          const CustomText(kStudentName, size: 20, weight: FontWeight.bold),
          const CustomText('IT student who enjoys building apps.',
              color: kGrey),
          const SizedBox(height: 8),
          CustomText('${provider.followers} Followers · 180 Following',
              weight: FontWeight.bold),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            children: [
              CustomButton(
                buttonName: provider.isFollowing ? 'Following' : 'Follow',
                onPressed: provider.toggleFollow,
              ),
              CustomButton(
                buttonName: 'Message',
                buttonType: 'outlined',
                onPressed: () => provider.setTab(3),
              ),
            ],
          ),
          const TabBar(
            tabs: [Tab(text: 'Posts'), Tab(text: 'About'), Tab(text: 'Photos')],
          ),
        ],
      ),
    );
  }

  Widget _about() {
    Widget section(IconData icon, String title, String info, String note) =>
        Card(
          clipBehavior: Clip.antiAlias,
          child: CustomInfo(
            title: title,
            info: info,
            description: note,
            leading: Icon(icon, color: kPrimary),
          ),
        );

    return ListView(
      padding: const EdgeInsets.all(8),
      children: [
        section(Icons.school, 'Education', 'National University Manila',
            'Bachelor of Science in Information Technology\n3rd Year'),
        section(Icons.location_on, 'Location', 'Manila, Philippines',
            'Where I am based'),
        section(Icons.lightbulb, 'Interests',
            'Web Development, Mobile App Development',
            'Programming, Technology'),
        section(Icons.sports_mma, 'Hobbies', 'Gaming, Boxing',
            'What I do in my free time'),
      ],
    );
  }
}
