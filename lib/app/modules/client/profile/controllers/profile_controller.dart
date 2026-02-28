import 'package:flutter/material.dart';
import 'package:frankieuka/app/routes/app_pages.dart';
import 'package:frankieuka/core/services/api_services/api_service.dart';
import 'package:frankieuka/core/services/theme_service.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  //TODO: Implement ProfileController

  final ApiService _apiService = ApiService();
  final ThemeService _themeService = ThemeService();
  final RxBool isLoggingOut = false.obs;

  final count = 0.obs;

  var notificationsEnabled = true.obs;
  late var isDarkMode = _themeService.isDarkMode.obs;

  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;
    // Add any API calls or local storage updates here
  }

  void toggleTheme(bool value) {
    if (isDarkMode.value != value) {
      _themeService.switchTheme();
      isDarkMode.value = value;
    }
  }

  void increment() => count.value++;

  /// Logout method - Deletes token and navigates to sign in
  Future<void> logout() async {
    try {
      isLoggingOut.value = true;
      
      debugPrint('🚪 Logging out user...');
      
      // Delete token from secure storage
      await _apiService.logout();
      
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
