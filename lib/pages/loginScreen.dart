import 'package:flutter/material.dart';
import 'package:what_app_ui/my_helper.dart';

import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  _LoginScreenState() {
    selectedCountry = contries[0];
  }
  String selectedCountry = "";
  var contries = [
    "Pakistan",
    "America",
    "Africa",
    "Italy",
    "India",
    "Australia",
    "Bangladesh",
  ];
  TextEditingController NumberController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 80),
          Center(
            child: MyHelper.CustomText(
              text: "Enter Your Phone Number",
              height: 20,
              color: Color(0xff00A884),
              fontweight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 30),
          MyHelper.CustomText(
            text: "Whatsapp will need to verify your phone",
            height: 16,
          ),
          MyHelper.CustomText(
            text: "Number carrier charges may apply",
            height: 16,
          ),
          MyHelper.CustomText(
            text: "what's my number",
            height: 16,
            color: Colors.green,
          ),
          SizedBox(height: 50),
          Padding(
            padding: EdgeInsets.only(left: 20, right: 20),
            child: DropdownButtonFormField(
              initialValue: selectedCountry,
              items: contries.map((e) {
                return DropdownMenuItem(child: Text(e), value: e);
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedCountry = newValue!;
                });
              },
              decoration: InputDecoration(
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff00A884)),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 40,
                child: TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "92+",
                    border: UnderlineInputBorder(
                      borderSide: BorderSide(color: Color(0xff00A884)),
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Color(0xff00A884)),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 290,
                child: TextField(
                  keyboardType: TextInputType.number,
                  controller: NumberController,
                  decoration: InputDecoration(
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Color(0xff00A884)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: MyHelper.CustomButton(
        callback: () {
          login(NumberController.text.toString());
        },
        buttonname: "Next",
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  login(String number) {
    if (number == "") {
      return ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Enter Your Phone Number"),
          backgroundColor: Color(0xff00A884),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => OtpScreen(phoneNumber: number)),
      );
    }
  }
}
