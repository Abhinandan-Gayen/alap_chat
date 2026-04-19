import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:traychat/chat_room_screen.dart';
import 'package:traychat/new_chat_screen.dart';
import 'package:traychat/controller/chat_room_controller.dart';
import 'package:traychat/login.dart';
import 'package:traychat/screen/setting/ui/setting.dart';

class HomeAllChatScreen extends StatefulWidget {
  const HomeAllChatScreen({super.key});

  @override
  State<HomeAllChatScreen> createState() => _HomeAllChatScreenState();
}

class _HomeAllChatScreenState extends State<HomeAllChatScreen> {
  final Chatcontroller chat = Get.put(Chatcontroller());
  TextEditingController search = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,

        title: Row(
          children: [
            Image.asset(
              "assest/applogo1.png",
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            Text("Alap"),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: PopupMenuButton(
              onSelected: (value) {
                if (value == "Logout") {
                  showDialog(
                    context: context,
                    builder: (context) => alertdilog(),
                  );
                } else if (value == 'Setting') {
                  Get.to(() => Setting());
                }
              },
              itemBuilder: (BuildContext context) => [
                PopupMenuItem(value: "share", child: Text("Share")),
                PopupMenuItem(value: 'Setting', child: Text("Setting")),
                PopupMenuItem(value: 'Logout', child: Text("Logout")),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          spacing: 10,
          children: [
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: search,
                    onChanged: (value) {
                      chat.search(value);
                    },
                    decoration: InputDecoration(
                      fillColor: const Color.fromARGB(254, 215, 212, 212),
                      filled: true,
                      prefixIcon: const Icon(Icons.search),
                      hintText: "Search",

                      // 1. Default Border (Sob khetre kaj korbe)
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          20,
                        ), // Ekhane radius set korun
                        borderSide: BorderSide
                            .none, // Border line thakbe na, shudhu shape thakbe
                      ),

                      // 2. Enabled Border (Jokhon box-ti select kora thakbe na)
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(254, 215, 212, 212),
                          width: 1,
                        ),
                      ),

                      // 3. Focused Border (Jokhon user search box-e click korbe)
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(254, 215, 212, 212),
                          width: 2,
                        ), // Click korle color change hobe
                      ),

                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Colors.red,
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [Text("Recent Chat", style: TextStyle(fontSize: 20))],
            ),

            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: chat.recentprofile(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(child: Text("No Chats Found"));
                  }
                  return Obx(() {
                    final docs = snapshot.data!.docs;
                    final filteredDocs = docs.where((doc) {
                      var data = doc.data() as Map<String, dynamic>;
                      String ui = data['receiver'];
                      List<String> madhab = ui.split('_');

                      String finaldata = "";
                      if (getx.username.value == madhab[0]) {
                        finaldata = madhab[1];
                      } else if (getx.username.value == madhab[1]) {
                        finaldata = madhab[0];
                      }

                      return finaldata.toLowerCase().contains(chat.searchvalue);
                    }).toList();

                    return ListView.builder(
                      itemCount: filteredDocs.length,

                      itemBuilder: (context, index) {
                        var data =
                            filteredDocs[index].data() as Map<String, dynamic>;
                        String ui = data['receiver'];
                        List<String> madhab = ui.split('_');
                        String finaldata = "";
                        if (getx.username.value == madhab[0]) {
                          finaldata = madhab[1];
                        } else if (getx.username.value == madhab[1]) {
                          finaldata = madhab[0];
                        }
                        if (finaldata.isEmpty) {
                          return Text("");
                        }

                        return InkWell(
                          onTap: () {
                            Get.to(
                              () => ChatRoomScreen(
                                profileicon: finaldata[0],
                                myid: getx.username.value,
                                otherUserId: finaldata,
                              ),
                            );
                          },
                          child: ListTile(
                            leading: CircleAvatar(
                              radius: 25,
                              child: Text(
                                finaldata[0],
                                style: TextStyle(fontSize: 25),
                              ),
                            ),
                            title: Text(
                              finaldata,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  });
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {
          Get.to(() => NewChatScreen());
          chat.searchvalue.value = "";
          search.text = "";
          Get.to(() => NewChatScreen());
        },
        child: Icon(Icons.add_comment, color: Colors.white, size: 30),
      ),
    );
  }
}

Widget alertdilog() {
  return AlertDialog(
    backgroundColor: Color(0xffF5F7FB),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    title: const Row(
      children: [
        Icon(Icons.logout, color: Colors.red),
        SizedBox(width: 8),
        Text("Logout"),
      ],
    ),
    content: const Text("Are you sure you want to logout from this device?"),
    actionsPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    actions: [
      TextButton(
        onPressed: () {
          Get.back();
        },
        child: const Text(
          "Cancel",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: () {
          setlogin();
          getx.singin.value = true;
          Get.offAll(() => Login());
        },
        child: const Text("Logout", style: TextStyle(color: Colors.white)),
      ),
    ],
  );
}

Future<void> setlogin() async {
  final SharedPreferences sp = await SharedPreferences.getInstance();
  sp.setBool('sc', false);
}
