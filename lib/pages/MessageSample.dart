import 'package:flutter/material.dart';

class MessageChat extends StatelessWidget {
  const MessageChat({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 80),
          child: Container(
            decoration: BoxDecoration(
                color: Color.fromRGBO(227, 233, 233, 1),
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                    bottomRight: Radius.circular(20))),
            padding: EdgeInsets.only(top: 10, bottom: 10, left: 25, right: 10),
            child: Text(
              "Hi DK Joya How are you What are you doing right now ",
              style: TextStyle(fontSize: 17),
            ),
          ),
        ),
        Container(
          alignment: Alignment.centerRight,
          margin: EdgeInsets.only(top: 20, left: 80, bottom: 15),
          decoration: BoxDecoration(
              color: Color(0xFFE4FDCA),
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  topLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20))),
          padding: EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 20),
          child: Text(
            "Hi I am Fine my dear frined and tell me about  ",
            style: TextStyle(fontSize: 17),
          ),
        ),
      ],
    );
  }
}
