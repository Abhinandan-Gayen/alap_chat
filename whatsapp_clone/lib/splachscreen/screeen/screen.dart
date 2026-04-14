import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:traychat/chatprofile.dart';
import 'package:traychat/login.dart' hide getx;
import 'package:traychat/navigationpage.dart';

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
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 34, 231, 106),
              Color.fromARGB(255, 21, 129, 102),
            ],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Logo
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Image.asset(
                  'assest/Alap.png',
                  width: 170,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 20),

              // Text
              Text(
                "Alap",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 50,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
