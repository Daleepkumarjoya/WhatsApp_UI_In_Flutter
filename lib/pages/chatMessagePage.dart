import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:what_app_ui/my_helper.dart';
import 'package:what_app_ui/pages/reply_message.dart';

import 'my_messages.dart';

class ChatMessage extends StatefulWidget {
  const ChatMessage({super.key});

  @override
  State<ChatMessage> createState() => _ChatMessageState();
}

class _ChatMessageState extends State<ChatMessage> {
  bool show = false;
  FocusNode focusnode = FocusNode();
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    focusnode.addListener(() {
      if (focusnode.hasFocus) {
        setState(() {
          show = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          "assets/images/wBackImg.jpg",
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          fit: BoxFit.cover,
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            toolbarHeight: 80,
            title: Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage("assets/images/man1.webp"),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyHelper.CustomText(
                      text: "Daleep Kumar",
                      height: 14,
                      color: Colors.white,
                      fontweight: FontWeight.bold,
                    ),
                    MyHelper.CustomText(
                      text: "Online",
                      height: 14,
                      color: Colors.white70,
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              IconButton(onPressed: () {}, icon: Icon(Icons.camera_alt_sharp)),
              IconButton(onPressed: () {}, icon: Icon(Icons.call)),
              IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
            ],
          ),
          body: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: PopScope(
              child: Stack(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.height - 140,
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        MyMessages(),
                        ReplyMessage(),
                        MyMessages(),
                        ReplyMessage(),
                        MyMessages(),
                        ReplyMessage(),
                        MyMessages(),
                        ReplyMessage(),
                        MyMessages(),
                        ReplyMessage(),
                        MyMessages(),
                        ReplyMessage(),
                        MyMessages(),
                        ReplyMessage(),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: MediaQuery.of(context).size.width - 65,
                              child: Card(
                                margin: EdgeInsets.only(
                                  left: 8,
                                  right: 2,
                                  bottom: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: TextFormField(
                                  controller: _controller,
                                  focusNode: focusnode,
                                  textAlignVertical: TextAlignVertical.center,
                                  keyboardType: TextInputType.multiline,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "Type a messages",
                                    prefixIcon: IconButton(
                                      onPressed: () {
                                        setState(() {
                                          show = true;
                                        });
                                      },
                                      icon: Icon(Icons.emoji_emotions),
                                    ),
                                    suffixIcon: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          onPressed: () {
                                            showModalBottomSheet(
                                              backgroundColor:
                                                  Colors.transparent,
                                              context: context,
                                              builder: (context) =>
                                                  myBottomSheet(),
                                            );
                                          },
                                          icon: Icon(Icons.attach_file),
                                        ),
                                        IconButton(
                                          onPressed: () {},
                                          icon: Icon(Icons.camera_alt),
                                        ),
                                      ],
                                    ),
                                    contentPadding: EdgeInsets.all(10),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                bottom: 14,
                                left: 5,
                                right: 2,
                              ),
                              child: CircleAvatar(
                                backgroundColor: Colors.green,
                                radius: 25,
                                child: IconButton(
                                  onPressed: () {
                                    setState(() {});
                                  },
                                  icon: Icon(Icons.send, color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                        show ? emojiselector() : Container(),
                      ],
                    ),
                  ),
                ],
              ),
              onPopInvokedWithResult: (show, value) {
                if (show) {
                  setState(() {
                    show = false;
                  });
                } else {
                  Navigator.pop(context);
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget myBottomSheet() {
    return Container(
      height: 280,
      width: MediaQuery.of(context).size.width,
      child: Card(
        margin: EdgeInsets.all(18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                  child: CircleAvatar(
                    backgroundColor: Colors.indigo,
                    radius: 30,
                    child: Icon(Icons.insert_drive_file, size: 30),
                  ),
                  onTap: () {},
                ),
                InkWell(
                  child: CircleAvatar(
                    backgroundColor: Colors.pink,
                    radius: 30,
                    child: Icon(Icons.camera_alt, size: 30),
                  ),
                  onTap: () {},
                ),
                InkWell(
                  child: CircleAvatar(
                    backgroundColor: Colors.purple,
                    radius: 30,
                    child: Icon(Icons.insert_photo, size: 30),
                  ),
                  onTap: () {},
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [Text("Document"), Text("Camera"), Text("Gallery")],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                  onTap: () {},
                  child: CircleAvatar(
                    backgroundColor: Colors.orange,
                    radius: 30,
                    child: Icon(Icons.headset, size: 30),
                  ),
                ),
                InkWell(
                  onTap: () {},
                  child: CircleAvatar(
                    backgroundColor: Colors.teal,
                    radius: 30,
                    child: Icon(Icons.location_pin, size: 30),
                  ),
                ),
                InkWell(
                  onTap: () {},
                  child: CircleAvatar(
                    backgroundColor: Colors.blue,
                    radius: 30,
                    child: Icon(Icons.person, size: 30),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [Text("Audio"), Text("Location"), Text("Contact")],
            ),
          ],
        ),
      ),
    );
  }

  Widget emojiselector() {
    return EmojiPicker(
      onEmojiSelected: (emoji, category) {
        setState(() {
          _controller.text = _controller.text + category.emoji;
        });
      },
    );
  }
}
