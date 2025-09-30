import 'package:flutter/material.dart';
import 'package:what_app_ui/my_helper.dart';
import 'package:what_app_ui/pages/profile_screen.dart';

class OtpScreen extends StatelessWidget {
  final String phoneNumber;
  OtpScreen({super.key, required this.phoneNumber});
  final TextEditingController otpController1 = TextEditingController();
  final TextEditingController otpController2 = TextEditingController();
  final TextEditingController otpController3 = TextEditingController();
  final TextEditingController otpController4 = TextEditingController();
  final TextEditingController otpController5 = TextEditingController();
  final TextEditingController otpController6 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 100),
            MyHelper.CustomText(
              text: "Verify Your Number",
              height: 20,
              color: Color(0xff00A884),
              fontweight: FontWeight.bold,
            ),
            SizedBox(height: 30),
            MyHelper.CustomText(
              text: "You have tried to register +91$phoneNumber",
              height: 16,
            ),
            MyHelper.CustomText(
              text: "recently. wait before requesting an sms or a a call",
              height: 16,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MyHelper.CustomText(text: "with Your Code", height: 16),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: MyHelper.CustomText(
                    text: "Wrong Number",
                    height: 16,
                    color: Color(0xff00A884),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MyHelper.CustomContainer(cont: otpController1),
                SizedBox(width: 10),
                MyHelper.CustomContainer(cont: otpController2),
                SizedBox(width: 10),
                MyHelper.CustomContainer(cont: otpController3),
                SizedBox(width: 10),
                MyHelper.CustomContainer(cont: otpController4),
                SizedBox(width: 10),
                MyHelper.CustomContainer(cont: otpController5),
                SizedBox(width: 10),
                MyHelper.CustomContainer(cont: otpController6),
              ],
            ),
            SizedBox(height: 30),
            MyHelper.CustomText(
              text: "did'nt receive code",
              height: 14,
              color: Color(0xff00A884),
            ),
          ],
        ),
      ),
      floatingActionButton: MyHelper.CustomButton(callback: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileScreen()));
      }, buttonname: "Next"),
    );
  }
}
