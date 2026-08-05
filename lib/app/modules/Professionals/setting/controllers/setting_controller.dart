import 'package:lavishly/core/services/api_services/shared_preferences_helper.dart';
import 'package:lavishly/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';
import 'package:lavishly/app/modules/Professionals/homeScreen/controllers/home_screen_controller.dart';

class SettingController extends GetxController {
  final count = 0.obs;
  var isPushNetification = true.obs;
  var isBookingAlert = true.obs;
  var isPaymentAlert = true.obs;
  final isLoading = false.obs;
  final NetworkCaller _networkCaller = NetworkCaller();

  Future<void> logout() async {
    await SharedPreferencesHelper.logout();
    Get.offAllNamed(Routes.SIGN_IN);
  }

  Future<void> deleteAccount() async {
    if (isLoading.value) return;

    isLoading.value = true;
    try {
      String? userID;
      try {
        final homeController = Get.find<HomeScreenController>();
        if (homeController.myProfile.value?.data?.id == null) {
          await homeController.fetchMyProfile();
        }
        userID = homeController.myProfile.value?.data?.id;
      } catch (e) {
        try {
          final homeController = Get.put(HomeScreenController());
          await homeController.fetchMyProfile();
          userID = homeController.myProfile.value?.data?.id;
        } catch (e2) {
          debugPrint('HomeScreenController fallback failed: $e2');
        }
      }

      if (userID == null || userID.isEmpty) {
        Get.snackbar(
          'Error',
          'Failed to retrieve User ID.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      final url =
          '${Urls.baseUrl}${Urls.deleteAccount}'.replaceAll('userID', userID);
      debugPrint('🚨 [DELETE ACCOUNT] URL: $url');

      final response = await _networkCaller.deleteRequest(url: url);

      if (response.isSuccess) {
        Get.snackbar(
          'Success',
          'Account deleted successfully.',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        await logout();
      } else {
        Get.snackbar(
          'Error',
          response.errorMessage.isNotEmpty
              ? response.errorMessage
              : 'Failed to delete account.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An unexpected error occurred: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void increment() => count.value++;
}
