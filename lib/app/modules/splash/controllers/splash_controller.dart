import 'package:flutter/material.dart';
import 'package:frankieuka/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../../../core/services/api_services/api_service.dart';
import '../../../../core/services/storage_service/storage_service.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    final ApiService apiService = ApiService();
    final StorageService storageService = StorageService();
    
    // splash delay
    await Future.delayed(const Duration(seconds: 2));
    final bool hasSeenOnboarding =  storageService.isOnboardingSeen;
    debugPrint('Onboarding seen: $hasSeenOnboarding');

    // first time installed -> onboarding
    if(!hasSeenOnboarding){
      Get.offAllNamed(Routes.ONBOARDING);
      return;
    }

    // Onboarding already seen -> Check token

    final String? token = await apiService.getValidToken();

    if(token !=null){
      // token is valid -> Decode role and navigate
      final userRole = apiService.decodeTokenRole(token);
      debugPrint('👤 Splash - User Role: $userRole');

      if(userRole != null){
        final roleUpper = userRole.toUpperCase();
        
        if(roleUpper == 'CLIENT' || roleUpper == 'PROFESSIONAL' || roleUpper == 'SUPER_ADMIN'){
          // Navigate to common shell screen for all supported roles
          debugPrint('🏠 Splash - Navigating to Parent Screen (Role: $userRole)...');
          Get.offAllNamed(Routes.PARENT_SCREEN);
        } else {
          // Unknown role, navigate to sign in
          debugPrint('⚠️ Unknown role ($userRole), navigating to Sign In...');
          Get.offAllNamed(Routes.SIGN_IN);
        }
      } else {
        // Role not found, navigate to sign in
        debugPrint('⚠️ Role not found in token, navigating to Sign In...');
        Get.offAllNamed(Routes.SIGN_IN);
      }
    }else{
      // token is invalid -> Sign in Screen
      Get.offAllNamed(Routes.SIGN_IN);
    }
  }
}
