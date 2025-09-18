import 'package:authentication/splash_screen.dart';
import 'package:authentication/view/intro_page.dart';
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
        Get.to(() => const SplashScreen()); // Show splash
        await Future.delayed(const Duration(seconds: 3));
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

  //  CHANGED: Logout method
  void logout() async {
    await _loginService.logout();
    Get.to(() => IntroPage()); //  navigate to intro page
  }
}
