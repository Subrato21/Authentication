import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:authentication/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter(); //  CHANGED: Initialize Hive
  await Hive.openBox('authBox'); //  CHANGED: Open a box to store token

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}



    // var box = Hive.box('authBox'); //  CHANGED: Access Hive box
    // String? accessToken = box.get('accessToken'); //  CHANGED: Get saved token
    // home: accessToken != null && accessToken.isNotEmpty
      //     ? const WelcomePage() //  CHANGED: Auto navigate if token exists
      //     : IntroPage(),
