import 'package:flutter/material.dart';
import 'package:what_app_ui/my_helper.dart';

class StatusPage extends StatelessWidget {
  const StatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    var statusContent = [
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep joya",
        "statustime": "12 min ago",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep joya",
        "statustime": "12 min ago",
      },
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep joya",
        "statustime": "12 min ago",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep joya",
        "statustime": "12 min ago",
      },
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep joya",
        "statustime": "12 min ago",
      },
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep joya",
        "statustime": "12 min ago",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep joya",
        "statustime": "12 min ago",
      },
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep joya",
        "statustime": "12 min ago",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep joya",
        "statustime": "12 min ago",
      },
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep joya",
        "statustime": "12 min ago",
      },
    ];

    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 30),
          Row(
            children: [
              SizedBox(width: 20),
              MyHelper.CustomText(text: 'STATUS', height: 20),
            ],
          ),
          SizedBox(height: 20),
          ListTile(
            leading: Padding(
              padding: EdgeInsets.only(left: 5),
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage("assets/images/ImgIcon.png"),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.green,
                      child: Center(
                        child: Icon(Icons.add, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            title: MyHelper.CustomText(text: "My Status", height: 22),
            subtitle: MyHelper.CustomText(
              text: "Tap to add Status Update",
              height: 17,
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyHelper.CustomText(text: "Recent Updates", height: 20),
                Icon(Icons.arrow_drop_down, color: Color(0xff5e5e5e)),
              ],
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(
                      statusContent[index]["img"].toString(),
                    ),
                  ),
                  title: MyHelper.CustomText(
                    text: statusContent[index]["name"].toString(),
                    height: 18,
                    fontweight: FontWeight.bold,
                  ),
                  subtitle: MyHelper.CustomText(
                    text: statusContent[index]["statustime"].toString(),
                    height: 15,
                  ),
                );
              },itemCount: statusContent.length,
            ),
          ),
        ],
      ),
    );
  }
}