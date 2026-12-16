# Connectly
**Laboratory Activity 2: Notification Screen**
Student: Joshua Alexis L. Garce
Section: INF 245

## Project Overview
Connectly is a simple social media app made with Flutter. It builds on Laboratory Activity 1 and adds a Notification Screen, bottom navigation, and a new color theme.

## Features
- 10 posts, some with images
- Like counter, comments, and share (copies the post text)
- 20 notifications with type icons and unread highlighting
- Five tabs with a changing AppBar title

Data is kept in memory, so likes, comments, and read status reset when the app restarts.

## Technologies Used
Flutter, Dart, Material widgets, Provider, flutter_screenutil

## How to Run
1. Open this folder in VS Code or Android Studio.
2. Run:
```bash
flutter create --project-name garce_mobprog --platforms=android .
```
3. In `android/app/src/main/AndroidManifest.xml`, set `android:label="Connectly"`.
4. Start an emulator, then run:
```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Laboratory Discussion
**"Discuss how you manage to do the posts and the notification efficiently. Also, how you've accomplished the enhancements stated, the challenges, and how you addressed them."**

I stored the 10 posts and 20 notifications as lists of data inside `AppProvider`. Instead of writing a separate widget for each one, I made one `NewsfeedCard` and one `NotificationTile` and reused them. `ListView.builder` creates only the items that are on or near the screen, so scrolling stays smooth.

Each post has an optional `imageAsset`. In the card, `if (post.imageAsset != null)` shows the `Image` widget only when there is a picture. If there is none, nothing is built and no empty space is left.

Provider holds the selected tab, the posts, and the notifications. When I like a post, add a comment, or read a notification, the provider calls `notifyListeners()` and the screen updates.

The selected tab number is used for three things: the highlighted item in the `BottomNavigationBar`, the screen shown by `IndexedStack`, and the title in the AppBar. This keeps them matched. For the new design, I put all the colors in `constants.dart` so every screen uses the same palette.

One challenge was keeping the different screens in sync, such as the unread badge and the notification list. I solved it by keeping the data in one provider. Another was that Flutter already has a class named `Notification`, so I named my model `AppNotification` to avoid confusion. I also used `IndexedStack` so each tab keeps its scroll position when I switch.

## Screenshots
With the app running, show each view and run the matching command in a second terminal:
```bash
flutter screenshot --out=01_home.png
flutter screenshot --out=02_post_with_image.png
flutter screenshot --out=03_post_without_image.png
flutter screenshot --out=04_notifications.png
flutter screenshot --out=05_navigation.png
```

## GitHub
If you already have the Activity 1 repository, copy these files into your local clone, then run:
```bash
git add .
git commit -m "Lab Activity 2 - Notification Screen"
git push
```
For a new repository, create an empty one on GitHub and run:
```bash
git init
git add .
git commit -m "Lab Activity 2 - Notification Screen"
git branch -M main
git remote add origin YOUR_GITHUB_REPOSITORY_URL
git push -u origin main
```
