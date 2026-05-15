import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';

class SignUpController extends GetxController {
  /// user role controller
  final RxString selectedUserRole = ''.obs;
  void toggleUserRole(String role) {
    selectedUserRole.value = role;
  }

  String? userEmail;
  String? userRole;

  /// Email verification controller

  /// create account api call method
  final NetworkCaller _networkCaller = NetworkCaller();

  late TextEditingController emailController = TextEditingController();
  final isSignUpLoading = false.obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> signUp() async {
    if (isSignUpLoading.value) return; // prevent double tap
    if (formKey.currentState?.validate() != true) return; // validate form

    isSignUpLoading.value = true;
    try {
      final email = emailController.text.trim();
      final role = selectedUserRole.value.toUpperCase();

      // prepare request body
      final Map<String, dynamic> requestBody = {"email": email, "role": role};

      log(
        '\n\n ========>> Sign up request: $requestBody to ${Urls.signUp}',
      );

      // call api
      final response = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.signUp}',
        body: requestBody,
        useToken: false,
      );

      log('\n\n ========>> Sign up response: ${response.responseData}');

      // handle successful response
      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;
        if (responseData['success'] == true) {
          log(
            '\n\naccount created and a verification code is sent to your email',
          );

          userRole = role;
          userEmail = email;
          Get.toNamed(Routes.EMAIL_VARIFICATION);

          // Clear only on success
          emailController.clear();
          selectedUserRole.value = '';
        } else {
          Get.snackbar(
            'Sign up error!',
            responseData['message'] ?? 'Unknown error',
            colorText: AppColors.white,
          );
          log('Sign up failed: ${responseData['message'] ?? 'Unknown error'}');
        }
      } else {
        Get.snackbar(
          'Sign up failed!',
          response.errorMessage,
          colorText: AppColors.white,
        );
        log('Sign up failed: ${response.errorMessage}');
      }

      isSignUpLoading.value = false;
    } catch (e, s) {
      debugPrint('\nUnexpected Error: $e \n Stacktrace: $s');
      Get.snackbar(
        'Error',
        'Something went wrong, Please try again later',
        colorText: AppColors.white,
      );
    } finally {
      isSignUpLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
  }

}
