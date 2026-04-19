import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Jodi tomar global getx instance lage
import 'package:traychat/controller/singincontroler.dart'; 

class NewChatController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // Reactive variables (.obs)
  var isLoading = true.obs;
  var registeredContacts = <Map<String, dynamic>>[].obs;
  var unregisteredContacts = <Contact>[].obs;
  var currentUsername = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeData();
  }

  Future<void> _initializeData() async {
    await _setName();
    await fetchContactsAndMatch();
  }

  Future<void> _setName() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    currentUsername.value = prefs.getString('name') ?? '';
    
    // Global controller update korar dorkar hole:
    try {
      Get.find<Getx>().username.value = currentUsername.value;
    } catch (e) {
      log("Global Getx controller not found: $e");
    }
  }

  Future<void> fetchContactsAndMatch() async {
    isLoading.value = true;

    if (await Permission.contacts.request().isGranted) {
      try {
        List<Contact> contacts = await FlutterContacts.getContacts(withProperties: true);
        QuerySnapshot userSnapshot = await _firestore.collection('users').get();
        List<QueryDocumentSnapshot> dbUsers = userSnapshot.docs;

        List<Map<String, dynamic>> tempRegistered = [];
        List<Contact> tempUnregistered = [];

        String normalizePhone(String phone) {
          return phone.replaceAll(RegExp(r'\D'), '');
        }

        for (var contact in contacts) {
          if (contact.phones.isNotEmpty) {
            String contactPhone = normalizePhone(contact.phones.first.number);
            bool isRegistered = false;

            for (var doc in dbUsers) {
              String dbPhone = normalizePhone(doc['phone']?.toString() ?? ''); 
              
              if (dbPhone == contactPhone && doc['uid'] != currentUsername.value) {
                tempRegistered.add({
                  'contactName': contact.displayName,
                  'userData': doc.data(),
                });
                isRegistered = true;
                break;
              }
            }

            if (!isRegistered) {
              tempUnregistered.add(contact);
            }
          }
        }

        registeredContacts.value = tempRegistered;
        unregisteredContacts.value = tempUnregistered;
        isLoading.value = false;

      } catch (e) {
        log("Error fetching contacts: $e");
        isLoading.value = false;
      }
    } else {
      isLoading.value = false;
      Get.snackbar("Permission Denied", "Please allow contact access to find friends.");
    }
  }
}