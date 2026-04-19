import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:traychat/chat_room_screen.dart';
// Path gulo tomar project onujayi thik kore nio
import 'package:traychat/controller/new_chat_controller.dart'; 

class NewChatScreen extends StatelessWidget {
  NewChatScreen({super.key});

  // Controller inject kora holo
  final NewChatController controller = Get.put(NewChatController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.blue),
        ),
        title: const Text(
          "New Chat",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      // Obx use kore UI update hobe jokhon controller er data change hobe
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator.adaptive());
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: CustomScrollView(
            slivers: [
              // Search Bar
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: TextField(
                    decoration: InputDecoration(
                      fillColor: Colors.grey.shade100,
                      filled: true,
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      hintText: "Search",
                      hintStyle: const TextStyle(color: Colors.grey),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),

              // Registered Contacts Section
              if (controller.registeredContacts.isNotEmpty) ...[
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      "Contacts on TrayChat",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      var registered = controller.registeredContacts[index];
                      var user = registered['userData'];
                      String displayName = registered['contactName'];

                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        onTap: () {
                          Get.off(
                            ChatRoomScreen(
                              profileicon: displayName[0].toUpperCase(),
                              myid: controller.currentUsername.value,
                              otherUserId: user['uid'],
                            ),
                          );
                        },
                        leading: CircleAvatar(
                          backgroundColor: Colors.blue.shade100,
                          radius: 25,
                          child: Text(
                            displayName[0].toUpperCase(),
                            style: const TextStyle(fontSize: 20, color: Colors.blue),
                          ),
                        ),
                        title: Text(
                          displayName,
                          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                        ),
                        subtitle: const Text("Hey there! I am using TrayChat", style: TextStyle(color: Colors.grey)),
                      );
                    },
                    childCount: controller.registeredContacts.length,
                  ),
                ),
              ],

              // Invite Contacts Section
              if (controller.unregisteredContacts.isNotEmpty) ...[
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 15.0),
                    child: Text(
                      "Invite to TrayChat",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      var contact = controller.unregisteredContacts[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          backgroundColor: Colors.grey.shade200,
                          radius: 25,
                          child: Text(
                            contact.displayName.isNotEmpty ? contact.displayName[0].toUpperCase() : '?',
                            style: const TextStyle(fontSize: 20, color: Colors.grey),
                          ),
                        ),
                        title: Text(
                          contact.displayName,
                          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                        ),
                        trailing: TextButton(
                          onPressed: () {
                            Get.snackbar("Invite", "Send an invite to ${contact.displayName}");
                          },
                          child: const Text(
                            "INVITE",
                            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                          ),
                        ),
                      );
                    },
                    childCount: controller.unregisteredContacts.length,
                  ),
                ),
              ]
            ],
          ),
        );
      }),
    );
  }
}