import 'package:flutter/cupertino.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/services/api_services/shared_preferences_helper.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';

class SignInController extends GetxController {
  //TODO: Implement SignInController

  /// password visibility controller
  final RxBool isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.toggle();
  }

  /// remember and forgot password controller
  final RxBool isRememberMe = false.obs;

  void toggleRememberMe() {
    isRememberMe.toggle();
  }

  /// sign in api call method
  final NetworkCaller _networkCaller = NetworkCaller();

  late TextEditingController emailController = TextEditingController();
  late TextEditingController passwordController = TextEditingController();

  final isSignInLoading = false.obs;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> signIn() async {
    if (isSignInLoading.value) return; // prevent double tap
    if (!formKey.currentState!.validate()) return; // validate form

    isSignInLoading.value = true;

    try {
      // prepare request body
      final requestBody = {
        "email": emailController.text.trim(),
        "password": passwordController.text,
      };

      // call api

      final response = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.login}',
        body: requestBody,
        useToken: false,
      );
      debugPrint('\n==========>> Login response: ${response.responseData}');

      // handle successful response
      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;

        if (responseData['success'] == true) {
          final token = responseData['data']['token'];

          if (token == null) {
            throw 'Token missing in Response';
          }

          // save token
          await SharedPreferencesHelper.saveAccessToken(token);
          debugPrint('\n✅ Saved token: $token');

          // Decode token to get user role
          final userRole = SharedPreferencesHelper.decodeTokenRole(token);
          debugPrint('👤 User Role: $userRole');

          // Navigate based on role
          if (userRole != null) {
            final roleUpper = userRole.toUpperCase();

            if (roleUpper == 'CLIENT' ||
                roleUpper == 'PROFESSIONAL' ||
                roleUpper == 'SUPER_ADMIN') {
              // Navigate to common shell screen for all supported roles
              debugPrint('🏠 Navigating to Parent Screen (Role: $userRole)...');
              Get.offAllNamed(Routes.PARENT_SCREEN);
            } else {
              // Unknown role, default to parent screen
              debugPrint(
                '⚠️ Unknown role ($userRole), navigating to default screen...',
              );
              Get.offAllNamed(Routes.PARENT_SCREEN);
            }
          } else {
            // If role not found in token, navigate to default
            debugPrint(
              '⚠️ Role not found in token, navigating to default screen...',
            );
            Get.offAllNamed(Routes.PARENT_SCREEN);
          }
        } else {
          Get.snackbar(
            'Login Error',
            responseData['message'] ?? 'Unknown error',
          );
        }
      } else {
        Get.snackbar('Login Failed', response.errorMessage);
      }

      emailController.clear();
      passwordController.clear();
      isSignInLoading.value = false;
    } catch (e, s) {
      debugPrint('\nUnexpected error: $e \nStacktrace: $s');
      Get.snackbar('Error', 'Something went wrong, Please try again later');
    } finally {
      //stop loading
      isSignInLoading.value = false;
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  // @override
  // void onClose() {
  //   // TODO: implement onClose
  //   super.onClose();
  //   emailController.dispose();
  //   passwordController.dispose();
  // }
}
