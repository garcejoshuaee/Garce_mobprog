# Laboratory Activity 1: Flutter Newsfeed Enhancement

Student: Joshua Alexis L. Garce
Section: INF 245

## Project Overview
A Facebook-inspired Flutter app with a Home Screen and a Newsfeed Screen. It uses Material widgets, Provider for state management, and flutter_screenutil for responsive sizing.

## Enhancements Implemented
1. **Post images:** posts can show a local image.
2. **Profile avatars:** each user has a `CircleAvatar` loaded from `assets/images`.
3. **Buttons:** Like, Comment, and Share use one reusable widget. Like increases the counter. Comment and Share show a placeholder message.

## Laboratory Discussion
**"Discuss how you integrate the Image to the newsfeed_card.dart and make it dynamic whether it has image or not."**

I added an `imageAsset` property to the `NewsfeedPost` model. It is a `String?`, so it can hold an image path or be `null`.

In `newsfeed_card.dart`, I used the `Image` widget with `AssetImage`, which loads a picture bundled with the app. The folder `assets/images/` is declared in `pubspec.yaml`.

```dart
if (post.imageAsset != null)
  Image(
    image: AssetImage(post.imageAsset!),
    width: double.infinity,
    fit: BoxFit.cover,
  ),
```

The image is dynamic because the path comes from the post data and is not typed directly into the card. The same card can therefore show a different picture for each post.

The `if` statement is the conditional rendering. If `imageAsset` has a value, Flutter builds the `Image`. The `!` tells Dart the value is not null at that point. `width: double.infinity` fills the card's width, and since no fixed height is set, the picture keeps its aspect ratio.

If a post has no image, `imageAsset` is `null`, so the widget is not built. No blank box or error appears, and the like count moves up directly below the text.

## Folder Structure
```text
Garce_mobprog/
├── assets/{fonts,images}/
├── lib/
│   ├── models/newsfeed_post.dart
│   ├── providers/newsfeed_provider.dart
│   ├── screens/{home_screen,newsfeed_screen}.dart
│   ├── widgets/{custom_text,newsfeed_card}.dart
│   ├── constant.dart
│   └── main.dart
├── test/widget_test.dart
├── pubspec.yaml
└── README.md
```
The `fonts` folder is empty on purpose; the app uses the default font.

## Installation
1. Install Flutter (3.32 or newer), Android Studio (for the emulator), and the Flutter extension for VS Code.
2. Open the `Garce_mobprog` folder in VS Code.
3. In the terminal, generate the Android platform files (needed once):
```bash
flutter create --project-name garce_mobprog --platforms=android .
```
4. Download the packages:
```bash
flutter pub get
```

## Run the Application
Start an Android emulator, then run:
```bash
flutter analyze
flutter test
flutter run
```

## Screenshots
- **Before:** run your original app and capture it before replacing it.
- **After:** while this app is running, open a second terminal and run:
```bash
flutter screenshot --out=after.png
```
You can also use the camera button on the emulator toolbar.

## Publish to GitHub
Create an empty repository on GitHub, then replace the placeholder URL:
```bash
git init
git add .
git commit -m "Flutter Newsfeed Enhancement"
git branch -M main
git remote add origin YOUR_GITHUB_REPOSITORY_URL
git push -u origin main
```
