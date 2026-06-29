// controller/theme_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  RxBool isDarkMode = false.obs;

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  void setDarkMode() {
    isDarkMode.value = true;
    Get.changeThemeMode(ThemeMode.dark);
  }

  void setLightMode() {
    isDarkMode.value = false;
    Get.changeThemeMode(ThemeMode.light);
  }
}