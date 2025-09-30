import 'dart:async';
import 'package:flutter/material.dart';
import '../my_helper.dart';
import 'onBoardingPage.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
        return MyOnBordingScreen();
      }));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage("assets/images/whatsApp.png")
              ),
              SizedBox(
                height: 10,
              ),
              MyHelper.CustomText(
                  text: "WhatsApp", height: 18, fontweight: FontWeight.bold)
            ],
          ),
        ));
  }
}
