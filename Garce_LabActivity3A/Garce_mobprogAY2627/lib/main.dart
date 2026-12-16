import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'constants.dart';
import 'providers/app_provider.dart';
import 'screens/home_screen.dart';

void main() => runApp(const ConnectlyApp());

class ConnectlyApp extends StatelessWidget {
  const ConnectlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        builder: (context, child) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: kAppName,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: kPrimary).copyWith(
              primary: kPrimary,
              secondary: kSecondary,
              surface: kWhite,
              onSurface: kText,
            ),
            scaffoldBackgroundColor: kBackground,
            appBarTheme: const AppBarTheme(
              backgroundColor: kPrimary,
              foregroundColor: kWhite,
            ),
          ),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
