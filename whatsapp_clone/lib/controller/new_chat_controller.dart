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

  String _getLast10Digits(String phone) {
    String digitsOnly = phone.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length > 10) {
      return digitsOnly.substring(digitsOnly.length - 10);
    }
    return digitsOnly;
  }

  Future<void> fetchContactsAndMatch() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 100));

    if (await Permission.contacts.request().isGranted) {
      try {
        List<Contact> contacts = await FlutterContacts.getContacts(
          withProperties: true,
        );
        QuerySnapshot userSnapshot = await _firestore.collection('users').get();

        List<Map<String, dynamic>> tempRegistered = [];
        List<Contact> tempUnregistered = [];

        Map<String, Map<String, dynamic>> dbUsersMap = {};

        for (var doc in userSnapshot.docs) {
          Map<String, dynamic> userData = doc.data() as Map<String, dynamic>;
          String dbPhone = _getLast10Digits(
            userData['phone']?.toString() ?? '',
          );

          if (dbPhone.isNotEmpty && userData['uid'] != currentUsername.value) {
            dbUsersMap[dbPhone] = userData;
          }
        }

        for (var contact in contacts) {
          if (contact.phones.isNotEmpty) {
            String contactPhone = _getLast10Digits(contact.phones.first.number);

            if (dbUsersMap.containsKey(contactPhone)) {
              tempRegistered.add({
                'contactName': contact.displayName,
                'userData': dbUsersMap[contactPhone],
              });
            } else {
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
