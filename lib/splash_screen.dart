import 'package:authentication/view/intro_page.dart';
import 'package:authentication/view/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  void _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 3));

    var box = Hive.box('authBox');
    String? accessToken = box.get('accessToken');

    if (accessToken != null && accessToken.isNotEmpty) {
      Get.off(() => const WelcomePage()); // Redirect to WelcomePage
    } else {
      Get.off(() => IntroPage()); // Redirect to IntroPage
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          'assets/images/authentication.png',
          width: 100,
          height: 200,
        ), // Simple splash UI
      ),
    );
  }
}
