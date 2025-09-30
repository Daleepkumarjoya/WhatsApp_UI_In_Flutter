// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:what_app_ui/my_helper.dart';
import 'package:what_app_ui/pages/settingPage.dart';
import 'package:what_app_ui/pages/statusPage.dart';

import 'call_page.dart';
import 'camerascreen.dart';
import 'chatPage.dart';
import 'contact_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 125,
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.camera_alt)),
              Tab(text: "CHATS"),
              Tab(text: "STATUS"),
              Tab(text: "CALLS"),
            ],
          ),
          title: MyHelper.CustomText(
            text: "WhatApp",
            height: 20,
            color: Colors.white,
            fontweight: FontWeight.bold,
          ),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(Icons.search, size: 30)),
            PopupMenuButton(
              itemBuilder: (BuildContext context) {
                return [
                  PopupMenuItem(
                    value: "New group",
                    child: MyHelper.CustomText(text: "New group", height: 16),
                  ),
                  PopupMenuItem(
                    child: MyHelper.CustomText(
                      text: "New broadcast",
                      height: 16,
                    ),
                    value: "New broadcast",
                  ),
                  PopupMenuItem(
                    child: MyHelper.CustomText(
                      text: "whatsapp web",
                      height: 16,
                    ),value: "whatsapp web",
                  ),
                  PopupMenuItem(
                    child: MyHelper.CustomText(
                      text: "Starred Message",
                      height: 16,
                    ),
                    value: "Starred Message",
                  ),
                  PopupMenuItem(
                    child: MyHelper.CustomText(text: "Settings", height: 16),value:"Settings",
                  ),
                ];
              },
            ),
          ],
        ),
        body: TabBarView(
          children: [
            //tab 1 for Camera Page
            CameraScreen(),
            //tab 2 for Chat Page
            Chatpage(),
            //tab 3 for status
            StatusPage(),
            //tab 4 for calls
            CallPage(),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ContactPage()),
            );
          },
          backgroundColor: Color(0xFF075E55),
          child: Icon(Icons.message, color: Colors.white),
        ),
      ),
    );
  }
}
