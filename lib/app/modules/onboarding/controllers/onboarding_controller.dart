import 'package:flutter/material.dart';
import 'package:frankieuka/app/routes/app_pages.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  //TODO: Implement OnboardingController

  final currentPage = 0.obs;
  final pageController = PageController();

  void nextPage() {
    if (currentPage.value < 3) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Navigate to home or complete onboarding
      Get.offAllNamed(Routes.SIGN_IN);
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
