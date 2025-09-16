import 'package:authentication/view/register_home_page.dart';
import 'package:authentication/view/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:authentication/controller/login_controller.dart';

class LoginHomePage extends StatelessWidget {
  final LoginController controller = Get.put(LoginController());
  LoginHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Page'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: controller.usernameController.value,
              decoration: const InputDecoration(
                hintText: 'Username',
              ),
            ),
            TextFormField(
              controller: controller.passwordController.value,
              decoration: const InputDecoration(
                hintText: 'Password',
              ),
            ),
            const SizedBox(height: 50),
            Obx(
              () {
                return InkWell(
                  onTap: controller.isLoading.value
                      ? null
                      : () async {
                          bool success = await controller.loginApi();
                          if (success) {
                            // Navigate to WelcomePage and remove login page from stack
                            Get.off(() => WelcomePage());
                          }
                        },
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : Container(
                          height: 45,
                          color: Colors.grey[700],
                          child: const Center(
                            child: Text(
                              'Login',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ),
                );
              },
            ),
            const SizedBox(
              height: 24,
            ),
            InkWell(
              onTap: () {
                Get.to(() => RegisterHomePage());
              },
              child: Container(
                height: 45,
                color: Colors.grey[700],
                child: Center(
                  child: Text('New here, Register now!',
                      style: TextStyle(color: Colors.black)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
