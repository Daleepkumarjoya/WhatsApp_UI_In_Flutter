import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:what_app_ui/my_helper.dart';

import 'homePage.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  TextEditingController nameController = TextEditingController();
  File? pickedImage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 80),
            MyHelper.CustomText(
              text: "Profile Screen",
              height: 20,
              color: Color(0xff00A884),
              fontweight: FontWeight.bold,
            ),
            SizedBox(height: 30),
            MyHelper.CustomText(
              text: "Please Provide Your name and an optional",
              height: 15,
            ),
            MyHelper.CustomText(text: "Profile Photo", height: 15),
            SizedBox(height: 20),
            GestureDetector(
              onTap: () {
                _myBottomSheet(context);
              },
              child:pickedImage == null? CircleAvatar(
                radius: 104,
                backgroundColor: Color(0xffd9d9d9),
                child: Image.asset(
                  "assets/images/camera.jpg",
                  fit: BoxFit.cover,
                  height: 40,
                ),
              ):CircleAvatar(
                radius: 104,
                backgroundImage: FileImage(pickedImage!),
              )
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 300,
                  child: TextField(
                    keyboardType: TextInputType.name,
                    controller: nameController,
                    decoration: InputDecoration(
                      hintText: "Type your name here",
                      hintStyle: TextStyle(color: Color(0xff5e5e5e)),
                      border: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff05AA82)),
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff05AA82)),
                      ),
                    ),
                  ),
                ),
                Icon(Icons.face),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: MyHelper.CustomButton(
        callback: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
        },
        buttonname: "Next",
      ),
    );
  }

  _myBottomSheet(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          width: 150,
          height: 200,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: () {
                      _myImage(ImageSource.camera);
                    },
                    icon: Icon(Icons.camera_alt, size: 80, color: Colors.grey),
                  ),
                  IconButton(
                    onPressed: () {
                      _myImage(ImageSource.gallery);
                    },
                    icon: Icon(Icons.image, size: 80, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  _myImage(ImageSource myImg) async {
    try {
      final photo = await ImagePicker().pickImage(source: myImg);
      if (photo == null) return;
      final tempImg = File(photo.path);
      setState(() {
        pickedImage = tempImg;
      });
    } catch (e) {
      return ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.green),
      );
    }
  }
}
