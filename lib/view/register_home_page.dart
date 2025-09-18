import 'package:authentication/view/login_home_page.dart';
import 'package:authentication/view/otp_home_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:authentication/controller/register_contoller.dart';

class RegisterHomePage extends StatelessWidget {
  final RegisterContoller registerController = Get.put(RegisterContoller());
  RegisterHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Registration Page'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: registerController.usernameController.value,
              decoration: InputDecoration(hintText: 'Email or Phone'),
            ),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: registerController.firstnameController.value,
                    decoration: InputDecoration(hintText: 'First Name'),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: registerController.lastnameController.value,
                    decoration: InputDecoration(hintText: 'Last Name'),
                  ),
                ),
              ],
            ),
            TextFormField(
              controller: registerController.passwordController.value,
              decoration: InputDecoration(hintText: 'Password'),
            ),
            SizedBox(height: 50),
            Obx(() {
              return InkWell(
                onTap: registerController.isLoading.value
                    ? null
                    : () async {
                        bool success = await registerController.registerApi();
                        if (success) {
                          // Navigate to verfiy page to register the user.
                          Get.off(
                            () => OtpHomePage(
                              username: registerController
                                  .usernameController.value.text,
                            ),
                          );
                        }
                      },
                child: registerController.isLoading.value
                    ? const CircularProgressIndicator()
                    : Container(
                        height: 45,
                        color: Colors.grey[700],
                        child: Center(
                            child: Text('Register',
                                style: TextStyle(color: Colors.black))),
                      ),
              );
            }),
            const SizedBox(
              height: 24,
            ),
            InkWell(
              onTap: () {
                Get.to(() => LoginHomePage());
              },
              child: Container(
                height: 45,
                color: Colors.grey[700],
                child: Center(
                    child: Text(
                  'Already have a account?',
                  style: TextStyle(color: Colors.black),
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
