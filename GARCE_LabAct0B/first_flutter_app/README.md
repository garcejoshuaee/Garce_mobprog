# First Flutter App — INF 245

Student: Joshua Alexis L. Garce  
Section: INF 245  
Project folder: `first_flutter_app`

## Important
This ZIP contains the Flutter application source and configuration files. The Flutter SDK is not available in the environment where this ZIP was prepared, so the Android/iOS platform folders have not been generated.

## Open and run in VS Code
1. Install the Flutter extension in VS Code (it also installs/recommends the Dart extension).
2. Extract this ZIP.
3. Open the `first_flutter_app` folder in VS Code.
4. Open Terminal > New Terminal.
5. Run:
   ```bash
   flutter create .
   ```
   This generates the platform folders for the devices installed on your computer while keeping the `lib/main.dart` app.
6. Select an emulator or connected device from the device selector.
7. Run:
   ```bash
   flutter pub get
   flutter run
   ```

## Hot Reload
1. Open `lib/main.dart`.
2. Change a visible text or its style and save the file.
3. If running in the terminal, press `r` for Hot Reload.

## Required changes already applied
- App bar title: `Joshua Alexis L. Garce`
- Section text: `INF 245`
- Flutter counter button is preserved.
