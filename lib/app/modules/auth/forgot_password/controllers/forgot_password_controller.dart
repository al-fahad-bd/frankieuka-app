import 'package:flutter/material.dart';
import 'package:frankieuka/app/modules/auth/forgot_password/views/forgot_email_varification.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> forgotPass() async {
    if (emailController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter your email',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    isLoading.value = true;
    try {
      final response = await NetworkCaller().postRequest(
        url: '${Urls.baseUrl}${Urls.forgotPass}',
        body: {'email': emailController.text.trim()},
        useToken: false,
      );

      if (response.isSuccess) {
        Get.to(() => const ForgotEmailVarification(), arguments: emailController.text.trim());
      } else {
        Get.snackbar('Error', response.errorMessage,
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong',
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
