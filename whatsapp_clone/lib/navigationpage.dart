import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:traychat/calls.dart';
import 'package:traychat/chatprofile.dart';
import 'package:traychat/controller/singincontroler.dart';
import 'package:traychat/profile/screen/profile.dart';
import 'package:traychat/recentchat.dart';
import 'package:traychat/status.dart';

class Navigationpage extends StatefulWidget {
  const Navigationpage({super.key});

  @override
  State<Navigationpage> createState() => _NavigationpageState();
}

class _NavigationpageState extends State<Navigationpage> {
  final Getx getx = Get.find<Getx>();

  int index = 0;

  final List pages = [Recentchat(), Status(), Calls(), AlapProfileScreen()];

  Future<void> setname() async {
    final sp = await SharedPreferences.getInstance();
    getx.username.value = sp.getString('name') ?? '';
  }

  Future<void> setphone() async {
    final sp = await SharedPreferences.getInstance();
    getx.phone.value = sp.getString('phone') ?? '';
  }

  @override
  void initState() {
    super.initState();
    setname();
    setphone();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.white,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assest/background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: pages[index],
      ),

      floatingActionButton: index == 0
          ? GestureDetector(
              onTap: () {
                Get.to(() => Chatprofile());
              },
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: AssetImage("assest/background.png"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Icon(Icons.add_comment, color: Colors.white, size: 30),
              ),
            )
          : null,

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: const BoxDecoration(
          // image: DecorationImage(
          //   image: AssetImage("assest/background.png"),
          //   fit: BoxFit.cover,
          // ),
          color: Colors.transparent,

          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            navItem(Icons.chat, "Chats", 0),
            navItem(Icons.update, "Updates", 1),
            navItem(Icons.call, "Calls", 2),
            navItem(Icons.person, "Profile", 3),
          ],
        ),
      ),
    );
  }

  Widget navItem(IconData icon, String label, int i) {
    bool isSelected = index == i;

    return GestureDetector(
      onTap: () {
        setState(() {
          index = i;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xffD9FDD3) // halka background
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: isSelected ? Colors.black : Colors.grey),
          ),

          const SizedBox(height: 6),

          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              color: isSelected ? Colors.white : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
