import 'package:flutter/material.dart';
import 'package:lavishly/app/routes/app_pages.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  final currentPage = 0.obs;
  final pageController = PageController();

  void nextPage() {
    if (currentPage.value < 3) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      skip();
    }
  }

  void skip() {
    Get.offAllNamed(Routes.SIGN_IN);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}

