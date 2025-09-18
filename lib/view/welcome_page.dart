import 'package:authentication/controller/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller =
        Get.put(LoginController()); //  CHANGED: Controller

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
                left: 80.0, right: 80, top: 240, bottom: 80),
            child: Image.asset('assets/images/welcome.png'),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              'Welcome to our App',
              textAlign: TextAlign.center,
              style: GoogleFonts.notoSerif(
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              controller.logout(); //  CHANGED: Logout button
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
