import 'package:flutter/material.dart';
import 'package:what_app_ui/pages/SplashScreen.dart';
import 'package:what_app_ui/pages/chatMessagePage.dart';
import 'package:what_app_ui/pages/homePage.dart';
import 'package:what_app_ui/pages/onBoardingPage.dart';
import 'package:what_app_ui/pages/settingPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xff00A884)),
        useMaterial3: false
      ),
      routes: {
        "/": (context) => SplashScreen(),
        "MyOnBordingScreen": (context) => MyOnBordingScreen(),
        "HomePage": (context) => HomePage(),
        "settingPage": (context) => SettingPage(),
        "ChatMessage": (context) => ChatMessage(),
      },
    );
  }
}
