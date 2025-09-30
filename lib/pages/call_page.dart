import 'package:flutter/material.dart';
import 'package:what_app_ui/my_helper.dart';

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  @override
  Widget build(BuildContext context) {
    var myCallContent = [
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep Joya",
        "message": "Hi Programmers how are you",
        "calltime": "05:30pm",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep Joya",
        "message": "Hi Programmers how are you",
        "calltime": "05:30pm",
      },
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep Joya",
        "message": "Hi Programmers how are you",
        "calltime": "05:30pm",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep Joya",
        "message": "Hi Programmers how are you",
        "calltime": "05:30pm",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep Joya",
        "message": "Hi Programmers how are you",
        "calltime": "05:30pm",
      },
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep Joya",
        "message": "Hi Programmers how are you",
        "calltime": "05:30pm",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep Joya",
        "message": "Hi Programmers how are you",
        "calltime": "05:30pm",
      },
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep Joya",
        "message": "Hi Programmers how are you",
        "calltime": "05:30pm",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep Joya",
        "message": "Hi Programmers how are you",
        "calltime": "05:30pm",
      },
      {
        "img": "assets/images/man1.webp",
        "name": "Daleep Joya",
        "message": "Hi Programmers how are you",
        "calltime": "05:30pm",
      },
      {
        "img": "assets/images/man2.jpg",
        "name": "Daleep Joya",
        "message": "Hi Programmers how are you",
        "calltime": "05:30pm",
      },
    ];

    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 25,
          ),
          MyHelper.CustomText(text: "Recent Calls", height: 18),
          Expanded(
              child: ListView.builder(itemBuilder: (context,index){
                return ListTile(
                  leading: CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage(myCallContent[index]["img"].toString()),
                  ),
                  title: MyHelper.CustomText(text: myCallContent[index]["name"].toString(), height: 18,fontweight: FontWeight.bold),
                  subtitle: MyHelper.CustomText(text: myCallContent[index]["calltime"].toString(), height: 16),
                  trailing: IconButton(onPressed: (){}, icon: Icon(Icons.call,color: Color(0xff00A884),)),
                );
              },itemCount: myCallContent.length,)
          )
        ],
      ),
    );
  }
}
