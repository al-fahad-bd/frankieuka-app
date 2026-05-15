import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:frankieuka/app/routes/app_pages.dart';

import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/constants/app_icons.dart';

import 'package:get/get.dart';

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
      final isDark = Theme.of(context).brightness == Brightness.dark;

      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          toolbarHeight: 0, // Keep it zero to avoid taking up space
        ),
        body: controller.screens[controller.selectedIndex.value],
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Container(
          padding: EdgeInsets.all(4.r),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primaryColor, width: 2.w),
          ),
          child: FloatingActionButton(
            backgroundColor: AppColors.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.r),
            ),
            elevation: 4,
            onPressed: () {
              if (isProfessional) {
                Get.toNamed(Routes.SERVICE);
              } else {
                Get.toNamed(Routes.CHATBOT);
              }
            },
            child: ImageIcon(
              AssetImage(
                isProfessional ? AppIcons.professional : AppIcons.aiChat,
              ),
              color: Colors.white,
            ),
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          surfaceTintColor: isDark ? const Color(0xFF001240) : Colors.white,
          clipBehavior: Clip.antiAliasWithSaveLayer,
          shape: const CircularNotchedRectangle(),
          notchMargin: 5.h,
          color: isDark ? const Color(0xFF101B37) : Colors.white,
          elevation: 10,
          child: Row(
            children: [
              // Items 0 to 1 (left side)
              ...List.generate(
                2,
                (index) => Expanded(
                  child: buildNavItem(
                    context: context,
                    controller: controller,
                    index: index,
                  ),
                ),
              ),

              // Magic: this pushes left and right items to edges
              const Spacer(),

              // Items 2 to 3 (right side)
              ...List.generate(
                controller.navIcons.length - 2,
                (i) => Expanded(
                  child: buildNavItem(
                    context: context,
                    controller: controller,
                    index: i + 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget buildNavItem({
    required int index,
    required BuildContext context,
    required ParentScreenController controller,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isProfessional = controller.userRole.value != 'CLIENT';
    final isSelected = controller.selectedIndex.value == index;
    final unselectedColor = isProfessional
        ? const Color(0xFF8E98FF)
        : (isDark ? AppColors.inputTextColor : const Color(0xFF717182));

    return GestureDetector(
      onTap: () => controller.changeIndex(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ImageIcon(
            AssetImage(controller.navIcons[index]['icon']),
            color: isSelected ? AppColors.primaryColor : unselectedColor,
          ),
          SizedBox(height: 4.h),
          Text(
            controller.navIcons[index]['title'],
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              fontSize: 10.sp,
              color: isSelected ? AppColors.primaryColor : unselectedColor,
            ),
          ),
        ],
      ),
    );
  }
}
