import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:authentication/controller/resent_otp_controller.dart';
//import 'package:authentication/view/login_home_page.dart';

class OtpHomePage extends StatelessWidget {
  final String username;
  final ResentOtpController otpController = Get.put(ResentOtpController());

  OtpHomePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    // inject username into controller
    otpController.username = username;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Verify Account",
          style: GoogleFonts.notoSerif(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Enter the verification code sent to $username',
              textAlign: TextAlign.center,
              style: GoogleFonts.notoSerif(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            TextFormField(
              controller: otpController.resentOtpNumberController,
              decoration: const InputDecoration(
                hintText: 'Verification Code',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 40),
            Obx(() {
              return InkWell(
                onTap: otpController.isLoading.value
                    ? null
                    : () async {
                        bool success = await otpController.resendOtpApi();
                        if (success) {
                          // after successful resenting OTP, navigate to login
                          //Get.off(() => LoginHomePage());
                        }
                      },
                child: Container(
                  height: 45,
                  color: Colors.grey[700],
                  child: Center(
                    child: otpController.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Resent Code',
                            style: TextStyle(color: Colors.white),
                          ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
