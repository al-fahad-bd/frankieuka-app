import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:lavishly/app/modules/auth/sign_up/controllers/sign_up_controller.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/services/api_services/shared_preferences_helper.dart';
import 'package:get/get.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/urls/urls.dart';
import '../../../../routes/app_pages.dart';

class EmailVerificationController extends GetxController {
  // TIMER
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

  void resendCode() {
    if (countdown.value == 0) {
      startTimer();
      resendOtp();
    }
  }

  final NetworkCaller _networkCaller = NetworkCaller();

  final signUpController = Get.find<SignUpController>();

  String get userEmail {
    if (Get.arguments != null &&
        Get.arguments is String &&
        (Get.arguments as String).isNotEmpty) {
      return Get.arguments as String;
    }
    return signUpController.userEmail ?? '';
  }

  final TextEditingController otpController = TextEditingController();
  final isLoading = false.obs;

  Future<void> verifyEmail() async {
    if (isLoading.value) return; // prevent double tap

    isLoading.value = true;

    try {
      final otpText = otpController.text.trim();
      // prepare request body
      final Map<String, dynamic> requestBody = {
        "email": userEmail,
        "otp": otpText,
      };

      // call api
      final response = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.verifyOtp}',
        body: requestBody,
        useToken: false,
      );
      log(
        '\n\n ========>> Sign up verification response: ${response.responseData}',
      );

      // handle successful response
      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;
        if (responseData['success'] == true) {
          debugPrint('\n\nEmail verified!!!');
          final token = responseData['data'];

          if (token == null || token.toString().isEmpty) {
            throw 'Token missing in Response';
          }

          // save token
          await SharedPreferencesHelper.saveAccessToken(token.toString());
          log('\nsaved token successfully');

          // Decode token to get user role and route correctly
          final userRole = SharedPreferencesHelper.decodeTokenRole(
            token.toString(),
          );
          log('Decoded verified user role: $userRole');

          if (userRole != null && userRole.toUpperCase() == 'CLIENT') {
            log('User is CLIENT. Navigating to Parent Screen...');
            // Get.offAllNamed(Routes.PARENT_SCREEN);
            Get.offAllNamed(Routes.PROFILE_SETUP);
          } else {
            log('User is PROFESSIONAL. Navigating to Profile Setup...');
            Get.offAndToNamed(Routes.PROFILE_SETUP);
          }
        } else {
          log('\n\nEmail verification failed!!!');
          Get.snackbar(
            'Verification error!',
            responseData['message'] ?? 'Unknown error',
            colorText: AppColors.white,
          );
        }
      } else {
        log('\n\nEmail verification failed!!!');
        Get.snackbar(
          'Verification failed!',
          response.errorMessage,
          colorText: AppColors.white,
        );
      }
    } catch (e, s) {
      log('\nUnexpected Error: $e \n Stacktrace: $s');
      Get.snackbar(
        'Error',
        'Something went wrong, Please try again later',
        colorText: AppColors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resendOtp() async {
    if (countdown.value > 0) return;

    isLoading.value = true;
    try {
      final response = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.resendOtp}',
        body: {'email': userEmail},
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

  String get formattedTime {
    int minutes = countdown.value ~/ 60;
    int seconds = countdown.value % 60;
    return '${minutes.toString().padLeft(1, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void onClose() {
    super.onClose();
    _timer?.cancel();
  }
}
