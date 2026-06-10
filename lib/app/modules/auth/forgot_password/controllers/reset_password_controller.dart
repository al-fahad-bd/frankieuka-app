import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lavishly/app/routes/app_pages.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';

class ResetPasswordController extends GetxController {
  final String email = Get.arguments ?? '';
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final isLoading = false.obs;
  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  void togglePasswordVisibility() =>
      isPasswordVisible.value = !isPasswordVisible.value;
  void toggleConfirmPasswordVisibility() =>
      isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;

  Future<void> resetPassword() async {
    if (passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill in all fields',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      Get.snackbar(
        'Error',
        'Passwords do not match',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    try {
      final response = await NetworkCaller().postRequest(
        url: '${Urls.baseUrl}${Urls.resetPass}',
        body: {
          'email': email,
          'newPassword': passwordController.text.trim(),
          'confirmPassword': confirmPasswordController.text.trim(),
        },
        useToken: false,
      );

      if (response.isSuccess) {
        Get.snackbar(
          'Success',
          'Password reset successfully',
          backgroundColor: const Color(0xFFCCA76A),
          colorText: Colors.white,
        );
        Get.offAllNamed(Routes.SIGN_IN);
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
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
