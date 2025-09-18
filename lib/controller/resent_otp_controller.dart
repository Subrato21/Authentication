import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:authentication/services/resent_otp_services.dart';

class ResentOtpController extends GetxController {
  final resentOtpNumberController = TextEditingController();
  String username = ''; // will be injected from RegisterHomePage

  RxBool isLoading = false.obs;

  final ResentOtpServices _otpServices = ResentOtpServices();

  Future<bool> resendOtpApi() async {
    isLoading(true);
    bool success = false;

    try {
      success = await _otpServices.resendOtp(username);

      if (success) {
        Get.snackbar(
          'OTP has been sent to your registered email or phone number',
          _otpServices.lastMessage,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'Failed to sent code',
          _otpServices.lastMessage,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Exception',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading(false);
    }

    return success;
  }

  @override
  void onClose() {
    resentOtpNumberController.dispose();
    super.onClose();
  }
}
