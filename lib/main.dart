// main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nadi_astrologer/controller/language_controller.dart';
import 'package:nadi_astrologer/view/bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Naadi Jothidam',
          theme: ThemeData(primarySwatch: Colors.red, fontFamily: 'Poppins'),
          home: const BottomBar(),
          initialBinding: BindingsBuilder(() {
            Get.put(LanguageController()); // Initialize language controller
          }),
        );
      },
    );
  }
  
}
