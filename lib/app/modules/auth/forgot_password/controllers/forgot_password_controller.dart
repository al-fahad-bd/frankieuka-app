import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lavishly/app/modules/auth/forgot_password/views/forgot_email_varification.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';

class ForgotPasswordController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final isLoading = false.obs;

  Future<void> forgotPass() async {
    if (emailController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter your email',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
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
        Get.to(
          () => const ForgotEmailVarification(),
          arguments: emailController.text.trim(),
        );
      } else {
        Get.snackbar(
          'Error',
          response.errorMessage,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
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
