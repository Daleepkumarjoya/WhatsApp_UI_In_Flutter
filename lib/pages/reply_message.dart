import 'package:flutter/material.dart';

class ReplyMessage extends StatefulWidget {
  const ReplyMessage({super.key});

  @override
  State<ReplyMessage> createState() => _ReplyMessageState();
}

class _ReplyMessageState extends State<ReplyMessage> {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width - 45,
        ),
        child: Card(
          elevation: 1,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          // color: Color(0xffdcf8c6),
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  right: 70,
                  left: 10,
                  top: 5,
                  bottom: 20,
                ),
                child: Text(
                  "I am Fine my dear Friend",
                  style: TextStyle(fontSize: 16),
                ),
              ),
              Positioned(
                bottom: 4,
                right: 10,
                child: Text("20:58", style: TextStyle(color: Colors.grey[600])),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
