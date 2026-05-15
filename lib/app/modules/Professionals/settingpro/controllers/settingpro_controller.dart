import 'package:flutter/material.dart';
import 'package:frankieuka/app/routes/app_pages.dart';
import 'package:frankieuka/core/services/api_services/shared_preferences_helper.dart';
import 'package:get/get.dart';

class SettingproController extends GetxController {
  final RxBool isLoggingOut = false.obs;

  var pushNotifications = true.obs;
  var bookingAlerts = true.obs;
  var paymentAlerts = true.obs;

  void togglePushNotifications() {
    pushNotifications.value = !pushNotifications.value;
  }

  void toggleBookingAlerts() {
    bookingAlerts.value = !bookingAlerts.value;
  }

  void togglePaymentAlerts() {
    paymentAlerts.value = !paymentAlerts.value;
  }

  /// Logout method - Deletes token and navigates to sign in
  Future<void> logout() async {
    try {
      isLoggingOut.value = true;

      debugPrint('🚪 Professional logging out...');

      // Delete token from shared preferences
      await SharedPreferencesHelper.logout();

      debugPrint('✅ Token deleted successfully');
      debugPrint('🔄 Redirecting to Sign In screen...');

      // Navigate to sign in screen and clear all previous routes
      Get.offAllNamed(Routes.SIGN_IN);

      // Show success message
      Get.snackbar(
        'Logged Out',
        'You have been successfully logged out',
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 2),
      );
    } catch (e) {
      debugPrint('❌ Logout error: $e');

      Get.snackbar(
        'Error',
        'Failed to logout. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoggingOut.value = false;
    }
  }
}
