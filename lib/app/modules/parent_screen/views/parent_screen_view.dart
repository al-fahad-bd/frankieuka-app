import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lavishly/app/routes/app_pages.dart';
import 'package:lavishly/app/shared_widgets/bottomnav.dart';
import 'package:lavishly/core/constants/app_colors.dart';

import '../controllers/parent_screen_controller.dart';

class ParentScreenView extends GetView<ParentScreenController> {
  const ParentScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.userRole.value == 'LOADING') {
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(color: AppColors.primaryColor),
          ),
        );
      }

      final isProfessional = controller.userRole.value != 'CLIENT';

      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          toolbarHeight: 0,
        ),
        body: controller.screens[controller.selectedIndex.value],
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: controller.selectedIndex.value,
          isProfessional: isProfessional,
          onTap: (index) => controller.changeIndex(index),
          onCenterTap: () {
            if (isProfessional) {
              Get.toNamed(Routes.SERVICE);
            } else {
              // Book Now: go straight to the artist list to pick and book.
              Get.toNamed(Routes.SEE_ALL_VIEWS);
            }
          },
        ),
      );
    });
  }
}
