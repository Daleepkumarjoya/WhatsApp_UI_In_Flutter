import 'package:flutter/material.dart';
import 'package:what_app_ui/my_helper.dart';

import 'chatMessagePage.dart';

class Chatpage extends StatefulWidget {
  const Chatpage({super.key});

  @override
  State<Chatpage> createState() => _ChatpageState();
}

class _ChatpageState extends State<Chatpage> {
  var myContent = [
    {
      "img": "assets/images/man1.webp",
      "name": "Daleep Joya",
      "message": "Hi Programmers how are you",
      "Messagetime": "05:30pm",
      "messageCount": "10",
    },
    {
      "img": "assets/images/man2.jpg",
      "name": "Daleep Joya",
      "message": "Hi Programmers how are you",
      "Messagetime": "05:30pm",
      "messageCount": "10",
    },
    {
      "img": "assets/images/man1.webp",
      "name": "Daleep Joya",
      "message": "Hi Programmers how are you",
      "Messagetime": "05:30pm",
      "messageCount": "10",
    },
    {
      "img": "assets/images/man2.jpg",
      "name": "Daleep Joya",
      "message": "Hi Programmers how are you",
      "Messagetime": "05:30pm",
      "messageCount": "10",
    },
    {
      "img": "assets/images/man2.jpg",
      "name": "Daleep Joya",
      "message": "Hi Programmers how are you",
      "Messagetime": "05:30pm",
      "messageCount": "10",
    },
    {
      "img": "assets/images/man1.webp",
      "name": "Daleep Joya",
      "message": "Hi Programmers how are you",
      "Messagetime": "05:30pm",
      "messageCount": "10",
    },
    {
      "img": "assets/images/man2.jpg",
      "name": "Daleep Joya",
      "message": "Hi Programmers how are you",
      "Messagetime": "05:30pm",
      "messageCount": "10",
    },
    {
      "img": "assets/images/man1.webp",
      "name": "Daleep Joya",
      "message": "Hi Programmers how are you",
      "Messagetime": "05:30pm",
      "messageCount": "10",
    },
    {
      "img": "assets/images/man2.jpg",
      "name": "Daleep Joya",
      "message": "Hi Programmers how are you",
      "Messagetime": "05:30pm",
      "messageCount": "10",
    },
    {
      "img": "assets/images/man1.webp",
      "name": "Daleep Joya",
      "message": "Hi Programmers how are you",
      "Messagetime": "05:30pm",
      "messageCount": "10",
    },
    {
      "img": "assets/images/man2.jpg",
      "name": "Daleep Joya",
      "message": "Hi Programmers how are you",
      "Messagetime": "05:30pm",
      "messageCount": "10",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: ListTile(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatMessage()));
              },
              leading: CircleAvatar(
                radius: 55,
                backgroundImage: AssetImage(myContent[index]["img"].toString(),),
              ),
              title: MyHelper.CustomText(
                text: myContent[index]["name"].toString(),
                height: 14,
                fontweight: FontWeight.bold,
              ),
              subtitle: MyHelper.CustomText(
                text: myContent[index]["message"].toString(),
                height: 13,
                color: Color(0xff889095),
              ),
              trailing: Column(
                children: [
                  MyHelper.CustomText(
                    text: myContent[index]["Messagetime"].toString(),
                    height: 12,
                    color: Color(0xff026500),
                  ),
                  CircleAvatar(
                    backgroundColor: Color(0xff036A01),
                    radius: 12,
                    child: MyHelper.CustomText(
                      text: myContent[index]["messageCount"].toString(),
                      height: 12,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        itemCount: myContent.length,
      ),
    );
  }
}
