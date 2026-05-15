import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/artist_details/controllers/artist_details_controller.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:get/get.dart';


class ArtistDetailsTapBar extends StatelessWidget {
   ArtistDetailsTapBar({super.key});
  final ArtistDetailsController controller = Get.find<ArtistDetailsController>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() => Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: AppColors.primaryColor,
              width: 1.2,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              controller.tabs.length,
              (index) {
                bool isSelected = controller.selectedTabIndex.value == index;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => controller.updateSelectedTabIndex(index),
                    child: AnimatedContainer(
                      alignment: Alignment.center,
                      duration: const Duration(milliseconds: 200),
                      padding:
                          EdgeInsets.symmetric(horizontal: 4.w, vertical: 10.h),
                      decoration: BoxDecoration(
                        color:
                            isSelected ? AppColors.primaryColor : Colors.transparent,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(index == 0 ? 8.r : 0),
                            bottomLeft: Radius.circular(index == 0 ? 8.r : 0),
                            topRight: Radius.circular(
                                index == controller.tabs.length - 1 ? 8.r : 0),
                            bottomRight: Radius.circular(
                                index == controller.tabs.length - 1 ? 8.r : 0)),
                      ),
                      child: Text(
                        controller.tabs[index],
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : (isDark
                                      ? AppColors.white
                                      : const Color(0xFF001A51)),
                              fontFamily: 'Urbanist',
                              fontWeight:
                                  isSelected ? FontWeight.w700 : FontWeight.w600,
                              fontSize: 11.sp,
                            ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ));
  }
}
