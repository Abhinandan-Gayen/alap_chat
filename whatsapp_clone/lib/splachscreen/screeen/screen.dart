import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:traychat/chatprofile.dart';
import 'package:traychat/login.dart' hide getx;
import 'package:traychat/screen/widget/custombottomNavigationBar.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    // Timer.periodic(Duration(seconds: 3), (timer) {
    //   Get.off(() => getx.privay.value ? Navigationpage() : Login());
    //   timer.cancel();
    // });
    Future.delayed(Duration(seconds: 3), () {
      Get.off(() => getx.privay.value ? Navigationpage() : Login());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Full screen width and height
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assest/image.png"),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
