import 'dart:developer';

import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:traychat/calls.dart';
import 'package:traychat/controller/singincontroler.dart';
import 'package:traychat/recentchat.dart';
import 'package:traychat/status.dart';

class Navigationpage extends StatefulWidget {
  const Navigationpage({super.key});

  @override
  State<Navigationpage> createState() => _NavigationpageState();
}

class _NavigationpageState extends State<Navigationpage> {
  final Getx getx = Get.find<Getx>();

  late SharedPreferences? Username;
  late SharedPreferences? sp;
  Future<void> setname() async {
    final SharedPreferences Username = await SharedPreferences.getInstance();
    getx.username.value = Username.getString('name') ?? '';
  }

  Future<void> setphone() async {
    final SharedPreferences phone = await SharedPreferences.getInstance();
    getx.phone.value = phone.getString('phone') ?? '';
  }

  int index = 0;
  List pagecall = [Recentchat(), Status(), Calls()];

  @override
  void initState() {
    super.initState();
    setname();
    setphone();
    log("Navigation");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: pagecall[index],
      bottomNavigationBar: AnimatedNotchBottomBar(
        kIconSize: 25,
        kBottomRadius: 20,
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
        notchBottomBarController: NotchBottomBarController(index: index),
        bottomBarItems: [
          const BottomBarItem(
            inActiveItem: Icon(Icons.chat, color: Colors.blueGrey),
            activeItem: Icon(Icons.chat, color: Colors.blueAccent),
            itemLabel: 'Chat',
          ),
          const BottomBarItem(
            inActiveItem: Icon(Icons.update, color: Colors.blueGrey),
            activeItem: Icon(Icons.update, color: Colors.blueAccent),
            itemLabel: 'Status',
          ),
          const BottomBarItem(
            inActiveItem: Icon(Icons.call, color: Colors.blueGrey),
            activeItem: Icon(Icons.call, color: Colors.blueAccent),
            itemLabel: 'Call',
            
          ),
          
        ],
      ),
    );
  }
}
