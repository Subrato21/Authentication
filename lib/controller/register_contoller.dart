import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:authentication/services/registration_services.dart';

class RegisterContoller extends GetxController {
  final usernameController = TextEditingController().obs;
  final firstnameController = TextEditingController().obs;
  final lastnameController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;

  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  final RegistrationServices _registrationServices = RegistrationServices();

  Future<bool> registerApi() async {
    isLoading(true);
    errorMessage('');
    bool success = false;

    try {
      success = await _registrationServices.registration(
        usernameController.value.text,
        firstnameController.value.text,
        lastnameController.value.text,
        passwordController.value.text,
      );
      if (success) {
        Get.snackbar(
          'Successfully Registered a New User',
          _registrationServices.lastMessage,
        );
      } else {
        Get.snackbar(
          "Registrations Failed!",
          _registrationServices.lastMessage,
        ); //failure message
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
