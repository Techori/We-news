import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/global.dart' as glb;

// --- CONTROLLER ---
// Manages the state for the settings page.
class SettingPageController extends GetxController {
  // Add any state variables you need here. For example:
  final RxString username = 'Username'.obs;
  final RxString userEmail = 'user@example.com'.obs;
  final RxBool isSubscription = false.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    username.value = glb.userName.value;
    userEmail.value = glb.userEmail.value;
    isSubscription.value = glb.isSubscription.value;
  }

  void toggleSubscription() {
    isSubscription.value = !isSubscription.value;
    glb.isSubscription.value = isSubscription.value;
  }
}


// --- VIEW ---
// Builds the UI for the settings page.

