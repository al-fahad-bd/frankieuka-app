import 'dart:async';
import 'package:flutter/material.dart';
import 'package:frankieuka/app/modules/auth/forgot_password/views/create_new_password.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

class ForgotEmailVariController extends GetxController {
  final String email = Get.arguments ?? '';
  final TextEditingController otpController = TextEditingController();
  final isLoading = false.obs;

  // Timer logic
  var countdown = 300.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    countdown.value = 300;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value > 0) {
        countdown.value--;
      } else {
        timer.cancel();
      }
    });
  }

  String get formattedTime {
    int minutes = countdown.value ~/ 60;
    int seconds = countdown.value % 60;
    return '${minutes.toString().padLeft(1, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void resendCode() {
    if (countdown.value == 0) {
      resendOtp();
    }
  }

  Future<void> verifyOtp() async {
    if (otpController.text.length < 6) {
      Get.snackbar(
        'Error',
        'Please enter a valid OTP',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    try {
      final response = await NetworkCaller().postRequest(
        // url: '${Urls.baseUrl}${Urls.verifyOtp}',
        url: '${Urls.baseUrl}${Urls.forgotverifyOtp}',
        body: {'email': email, 'otp': otpController.text.trim()},
        useToken: false,
      );

      if (response.isSuccess) {
        Get.to(() => const CreateNewPassword(), arguments: email);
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

  Future<void> resendOtp() async {
    if (countdown.value > 0) return;

    isLoading.value = true;
    try {
      final response = await NetworkCaller().postRequest(
        url: '${Urls.baseUrl}${Urls.resendOtp}',
        body: {'email': email},
        useToken: false,
      );

      if (response.isSuccess) {
        Get.snackbar(
          'Success',
          'OTP resent successfully',
          backgroundColor: const Color(0xFFCCA76A),
          colorText: Colors.white,
        );
        startTimer();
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
    _timer?.cancel();
    super.onClose();
  }
}
