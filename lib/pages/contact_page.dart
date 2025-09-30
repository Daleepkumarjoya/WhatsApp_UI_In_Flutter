import 'package:flutter/material.dart';
import 'package:what_app_ui/my_helper.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    var myContactArray = [
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep Joya",
        "status": "Cool",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep Joya",
        "status": "Cool",
      },
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep Joya",
        "status": "Cool",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep Joya",
        "status": "Cool",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep Joya",
        "status": "Cool",
      },
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep Joya",
        "status": "Cool",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep Joya",
        "status": "Cool",
      },
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep Joya",
        "status": "Cool",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep Joya",
        "status": "Cool",
      },
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep Joya",
        "status": "Cool",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep Joya",
        "status": "Cool",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Contact"),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert_sharp)),
        ],
      ),
      body: Expanded(
        child: ListView.builder(
          itemBuilder: (context, index) {
            return ListTile(
              leading: CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage(
                  myContactArray[index]["img"].toString(),
                ),
              ),
              title: MyHelper.CustomText(
                text: myContactArray[index]["name"].toString(),
                height: 16,
                fontweight: FontWeight.bold,
              ),
              subtitle: MyHelper.CustomText(
                text: myContactArray[index]["status"].toString(),
                height: 16,
              ),
            );
          },
          itemCount: myContactArray.length,
        ),
      ),
    );
  }
}
