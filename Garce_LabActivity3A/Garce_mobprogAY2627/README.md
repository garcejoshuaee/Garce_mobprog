# Connectly
**Lab Activity 3 – Profile Screen**
Student: Joshua Alexis L. Garce
Section: INF 245

## Project Overview
Connectly is a simple social media app made with Flutter. This activity adds a Profile Screen that reuses widgets from earlier activities.

## Features
- Home, Newsfeed, Notifications, Messages, and Profile navigation
- Likes, comments, share, and read/unread notifications
- Profile with cover photo, Follow and Message buttons
- Posts, About, and Photos tabs
- Asset and network images with placeholders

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
**"Discuss how you integrate the widgets to another screen. What are the challenges that you've encountered and how you addressed it."**

I reused widgets by giving them parameters, so each screen only passes in its own data.

On the Profile Screen, `CustomButton` is used for both Follow and Message. Follow uses the default elevated style, while Message uses `buttonType: "outlined"`. I renamed the newsfeed card to `PostCard` and used it in the Newsfeed and in the Posts tab, which only shows my own posts. Since both use the same Provider data, a like in one place also shows in the other.

I renamed the notification widget to `CustomInfo` and made it more general. It now displays the About sections and also the notifications. For the Photos tab, I used `GridView.builder` with two or three columns depending on the screen width.

For images, I made `AppImage`. It uses `Image.asset` for local files and `Image.network` for links. If the value is empty or loading fails, it shows a placeholder.

One challenge was scrolling, because the profile header and the tab contents both need to scroll. I used `NestedScrollView` to handle it. Another was that renaming files can break imports, so I updated every file that used the old names. Images with wrong or missing paths were also a concern, which is why I added the fallback in one place.

## Screenshots
Run the app, open each view, then use `flutter screenshot --out=name.png` for: profile and buttons, Posts tab, About tab, Photos tab, and the same post in Newsfeed and Profile (like it first).

## GitHub
In your existing local repository:
```bash
git add .
git commit -m "Lab Activity 3 - Profile Screen"
git push
```
