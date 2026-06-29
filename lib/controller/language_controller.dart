// controller/language_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageController extends GetxController {
  // Observable language state: true = English, false = Tamil
  var isEnglish = true.obs;

  // Language toggle method
  void toggleLanguage() {
    isEnglish.value = !isEnglish.value;
    update();
  }

  // Get current language status
  bool get isEnglishValue => isEnglish.value;
}
