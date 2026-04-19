import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:traychat/controller/singincontroler.dart';

class NewChatController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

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
        List<Contact> contacts = await FlutterContacts.getContacts(
          withProperties: true,
        );
        QuerySnapshot userSnapshot = await _firestore.collection('users').get();
        List<QueryDocumentSnapshot> dbUsers = userSnapshot.docs;

        List<Map<String, dynamic>> tempRegistered = [];
        List<Contact> tempUnregistered = [];

        String getLast10Digits(String phone) {
          String digitsOnly = phone.replaceAll(RegExp(r'\D'), '');

          if (digitsOnly.length > 10) {
            return digitsOnly.substring(digitsOnly.length - 10);
          }
          return digitsOnly;
        }

        for (var contact in contacts) {
          if (contact.phones.isNotEmpty) {
            String contactPhone = getLast10Digits(contact.phones.first.number);

            bool isRegistered = false;

            for (var doc in dbUsers) {
              String dbPhone = getLast10Digits(doc['phone']?.toString() ?? '');

              if (dbPhone == contactPhone &&
                  doc['uid'] != currentUsername.value) {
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
      Get.snackbar(
        "Permission Denied",
        "Please allow contact access to find friends.",
      );
    }
  }
}
