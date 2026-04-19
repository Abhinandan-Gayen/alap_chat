import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:traychat/chat.dart';
import 'package:traychat/chatprofile.dart';
import 'package:traychat/controller/chatcontroller.dart';
import 'package:traychat/login.dart' hide getx;
import 'package:traychat/screen/setting/ui/setting.dart';

class Recentchat extends StatefulWidget {
  const Recentchat({super.key});

  @override
  State<Recentchat> createState() => _RecentchatState();
}

class _RecentchatState extends State<Recentchat> {
  final Chatcontroller chat = Get.put(Chatcontroller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        // ignore: deprecated_member_use
        // backgroundColor: Color(0xff7349EF).withOpacity(0.3),
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        centerTitle: true,

        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assest/applogo.png",
              width: 50,
              height: 60,
              fit: BoxFit.cover,
            ),
            SizedBox(width: 8),
            Text("ALAP", style: TextStyle(color: Colors.white, fontSize: 30)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: PopupMenuButton(
              icon: Icon(
                Icons.more_vert_outlined,
                color: Colors.white,
                size: 30,
              ),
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
        bottom: AppBar(
          backgroundColor: Colors.transparent,
          title: Text("Recent Chat", style: TextStyle(color: Colors.white)),
        ),
        // bottom: AppBar(
        //   backgroundColor: Colors.transparent,
        //   title: Container(
        //     padding: EdgeInsets.symmetric(horizontal: 10),
        //     height: 50,
        //     decoration: BoxDecoration(
        //       color: Color(0xffF5F5F2),
        //       borderRadius: BorderRadius.circular(20),
        //     ),
        //     child: Row(
        //       spacing: 8,
        //       children: [
        //         Expanded(
        //           child: TextFormField(
        //             decoration: InputDecoration(
        //               prefixIcon: Icon(Icons.search),
        //               border: InputBorder.none,
        //               hintText: "Search",
        //             ),
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assest/background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 5),

            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: chat.recentprofile(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(child: Text("No Chats Found"));
                  }

                  final docs = snapshot.data!.docs;

                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                      var data = docs[index].data() as Map<String, dynamic>;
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
                            () => Chat(
                              profileicon: finaldata[0],
                              myid: getx.username.value,
                              otherUserId: finaldata,
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 175, 160, 249),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                              bottomRight: Radius.circular(20),
                            ),
                          ),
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
                                color: Color.fromARGB(255, 46, 19, 86),
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // floatingActionButton: GestureDetector(
      //   onTap: () {
      //     Get.to(() => Chatprofile());
      //   },
      //   child: Container(
      //     width: 50,
      //     height: 50,
      //     decoration: BoxDecoration(
      //       borderRadius: BorderRadius.circular(10),
      //       image: DecorationImage(
      //         image: AssetImage("assest/background.png"),
      //         fit: BoxFit.cover,
      //       ),
      //     ),
      //     child: Icon(Icons.add_comment, color: Colors.white, size: 30),
      //   ),
      // ),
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
