import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lavishly/app/routes/app_pages.dart';

import 'package:lavishly/core/constants/app_colors.dart';
import 'package:lavishly/core/constants/app_icons.dart';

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
            boxShadow: (!isProfessional && controller.selectedIndex.value == 2)
                ? [
                    BoxShadow(
                      color: AppColors.primaryColor.withValues(alpha: 0.5),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: FloatingActionButton(
            backgroundColor: AppColors.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.r),
            ),
            elevation: (!isProfessional && controller.selectedIndex.value == 2)
                ? 6
                : 4,
            onPressed: () {
              if (isProfessional) {
                Get.toNamed(Routes.SERVICE);
              } else {
                controller.changeIndex(2);
              }
            },
            child: ImageIcon(
              AssetImage(
                isProfessional ? AppIcons.professional : AppIcons.booking,
              ),
              color: Colors.white,
            ),
          ),
        ),
        bottomNavigationBar: Container(
          height: 85.h,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF101B37) : Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            child: Row(
              children: [
                // Items 0 to 1 (left side)
                ...List.generate(
                  2,
                  (index) => Expanded(
                    child: buildNavItem(
                      context: context,
                      controller: controller,
                      itemIndex: index,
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
                      itemIndex: i + 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget buildNavItem({
    required int itemIndex,
    required BuildContext context,
    required ParentScreenController controller,
  }) {
    final navItem = controller.navIcons[itemIndex];
    final targetIndex = (navItem['index'] as int?) ?? itemIndex;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isProfessional = controller.userRole.value != 'CLIENT';
    final isSelected = controller.selectedIndex.value == targetIndex;
    final unselectedColor = isProfessional
        ? const Color(0xFF8E98FF)
        : (isDark ? AppColors.inputTextColor : const Color(0xFF717182));

    return GestureDetector(
      onTap: () => controller.changeIndex(targetIndex),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 10.h),
          ImageIcon(
            AssetImage(navItem['icon']),
            color: isSelected ? AppColors.primaryColor : unselectedColor,
          ),
          SizedBox(height: 4.h),
          Text(
            navItem['title'],
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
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
