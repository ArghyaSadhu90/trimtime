import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../customer/customer_home_screen.dart';
import '../common/common_login_selection_screen.dart';

class LanguageController extends GetxController {
  final box = GetStorage();

  void setLanguage(Locale locale) {
    Get.updateLocale(locale);
    box.write('language_code', locale.languageCode);
  }

  Locale getSavedLocale() {
    String? code = box.read('language_code');
    if (code != null && code.isNotEmpty) {
      return Locale(code);
    }
    return const Locale('en');
  }

  void proceedAfterLanguageSelection() {
    bool isLoggedIn = box.read('is_logged_in') ?? false;
    String? userRole = box.read('user_role');

    if (isLoggedIn && userRole == 'customer') {
      Get.offAll(() => CustomerHomeScreen());
    } else {
      Get.offAll(() => CommonLoginSelectionScreen());
    }
  }
}
