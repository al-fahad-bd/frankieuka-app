import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/services/api_services/shared_preferences_helper.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

class ChangePasswordController extends GetxController {
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();

  final RxBool isLoading = false.obs;
  final NetworkCaller _networkCaller = NetworkCaller();

  Future<void> changePassword() async {
    if (oldPasswordController.text.isEmpty ||
        newPasswordController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields');
      return;
    }

    isLoading.value = true;
    try {
      final token = await SharedPreferencesHelper.getAccessToken();
      if (token == null) {
        Get.snackbar('Error', 'Session expired. Please login again.');
        log('No access token found. User needs to login again.$token');
        // Optionally navigate to login
        return;
      }

      final body = {
        "oldPassword": oldPasswordController.text,
        "newPassword": newPasswordController.text,
      };

      final response = await _networkCaller.putRequest(
        url: '${Urls.baseUrl}${Urls.changePass}',
        body: body,
      );

      if (response.isSuccess) {
        Get.snackbar('Success', 'Password changed successfully');
        log('Password changed successfully.');
        oldPasswordController.clear();
        newPasswordController.clear();
        Get.back();
      } else {
        Get.snackbar('Error', response.errorMessage);
        log('Failed to change password: ${response.errorMessage}');
      }
    } catch (e) {
      log('Error changing password: $e');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    super.onClose();
  }
}
