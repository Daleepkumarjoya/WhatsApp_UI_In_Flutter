import 'package:flutter/material.dart';
import '../my_helper.dart';
import 'loginScreen.dart';

class MyOnBordingScreen extends StatefulWidget {
  const MyOnBordingScreen({super.key});

  @override
  State<MyOnBordingScreen> createState() => _MyOnBordingScreenState();
}

class _MyOnBordingScreenState extends State<MyOnBordingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/onBoardingLogo.png"),
            SizedBox(height: 20),
            MyHelper.CustomText(
              text: "Welcome To WhatsApp",
              height: 20,
              color: Colors.black,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MyHelper.CustomText(text: "Read out", height: 15),
                MyHelper.CustomText(
                  text: "Privacy Policy",
                  height: 15,
                  color: Color(0xFF0c42cc),
                ),
                MyHelper.CustomText(
                  text: "Tap''Agree and Continue''",
                  height: 15,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MyHelper.CustomText(text: "to accept the", height: 15),
                MyHelper.CustomText(
                  text: "Teams of Services",
                  height: 15,
                  color: Color(0xFF0c42cc),
                ),
              ],
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
      floatingActionButton: MyHelper.CustomButton(
        callback: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
        },
        buttonname: "Agree and Continue",
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
