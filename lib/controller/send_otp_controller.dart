import 'package:authentication/services/send_otp_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SendOtpController extends GetxController {
  final sentOtpNumberController = TextEditingController().obs;
  String username = ''; //  injected from OtpHomePage

  RxBool isLoading = false.obs;

  final SendOtpServices _sentotpServices = SendOtpServices();

  Future<bool> sendOtpApi() async {
    isLoading(true);
    bool success = false;

    try {
      success = await _sentotpServices.sendOTP(
        username,
        sentOtpNumberController.value.text,
      );

      if (success) {
        Get.snackbar(
          'Congratulations',
          _sentotpServices.lastMessage,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'Verification failed, enter correct code',
          _sentotpServices.lastMessage,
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
    sentOtpNumberController.value.dispose();
    super.onClose();
  }
}
