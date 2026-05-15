import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../routes/app_pages.dart';
import '../../controllers/home_controller.dart';

class TopCategoriesSection extends StatelessWidget {
  TopCategoriesSection({super.key});

  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Text(
            'Top Categories',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontFamily: 'Urbanist',
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.white : const Color(0xFF001A51),
            ),
          ),
        ),
        SizedBox(height: 20.h),
        SizedBox(
          height: 110.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.categories.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Get.toNamed(
                    Routes.CATEGORY,
                    arguments: controller.categories[index].title,
                  );
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                        left: index == 0 ? 20.w : 6.w,
                        right: index == controller.categories.length - 1
                            ? 20.w
                            : 6.w,
                      ),
                      padding: EdgeInsets.all(16.r),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: controller.categories[index].color,
                      ),
                      child: Image.asset(
                        controller.categories[index].icon,
                        width: 30.w,
                        height: 30.h,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      controller.categories[index].title,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 12.sp,
                        color: isDark
                            ? AppColors.inputTextColor
                            : const Color(0xFF717182),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
