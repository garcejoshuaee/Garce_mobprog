# Connectly
**Lab Activity 4 – Detail Screen**
Student: Joshua Alexis L. Garce
Section: INF 245

## Project Overview
Connectly is a simple social media app made with Flutter. This activity adds a Detail Screen for posts.

## Features
- Home, Newsfeed, Notifications, Messages, and Profile screens
- Clickable posts that open a Detail Screen
- Like and unlike, synced across screens
- Comments and share
- Notifications with profile images, which open the related post for likes and comments

## Technologies Used
Flutter, Dart, Material widgets, Provider, flutter_screenutil

## How to Run
```bash
flutter create --project-name garce_mobprog --platforms=android .
flutter pub get
flutter analyze
flutter test
flutter run
```
In `android/app/src/main/AndroidManifest.xml`, set `android:label="Connectly"` and add this line above `<application>` so network images also load in release builds:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

## Laboratory Discussion
**Making PostCard clickable.** I wrapped the card's content in an `InkWell`, so tapping it opens the post. The Like, Comment, and Share buttons still do their own actions.

**Passing information.** I used `Navigator.push` and gave `DetailScreen` the username, content, date, like count, post image, and profile image of the selected post. I also pass the post itself so the screen can update it.

**Notification images.** Each notification sends its sender's image to `CustomInfo`, which shows it as a round avatar. If the value is empty or the image fails to load, `Icons.person` appears.

**Like count.** Tapping Like adds 1 and changes the button to Liked. Tapping again removes the like, so the count cannot keep going up.

**Provider.** The Detail Screen, Newsfeed, and Profile all use the same post object from `AppProvider`. After a like, `notifyListeners()` updates every screen, so the numbers match.

**Challenges.** At first, a separate count on the detail page seemed easy, but it would not match the Newsfeed. I solved this by sharing one post object. The Detail Screen also needed the same Comment and Share actions as the card, so I moved them into functions both can use.

## Screenshots
- Before: run the Lab Activity 3 app and capture the post card and a notification.
- After: capture the clickable post, the Detail Screen with and without an image, Like before and after, and notifications with an image and with the person icon (Loki).

Use `flutter screenshot --out=name.png`.

## GitHub
In your existing local repository:
```bash
git add .
git commit -m "Lab Activity 4 - Detail Screen"
git push
```
