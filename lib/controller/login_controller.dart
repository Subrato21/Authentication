import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:authentication/services/login_services.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;

  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  final LoginServices _loginService = LoginServices();

  Future<bool> loginApi() async {
    isLoading(true);
    errorMessage('');
    bool success = false;

    try {
      success = await _loginService.login(
        usernameController.value.text,
        passwordController.value.text,
      );

      if (success) {
        Get.snackbar('Login Successful', 'Congratulations!');
      } else {
        Get.snackbar('Login Failed', _loginService.lastMessage);
      }
    } catch (e) {
      errorMessage(e.toString());
      Get.snackbar('Exception', errorMessage.value);
    } finally {
      isLoading(false);
    }

    return success;
  }
}
