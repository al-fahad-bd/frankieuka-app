// Time Picker Modal
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/utils/utils.dart';
import '../../controllers/artist_details_controller.dart';

class CustomTimePicker extends StatelessWidget {
  final ArtistDetailsController controller;

  const CustomTimePicker({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceColor : Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.r),
          topRight: Radius.circular(24.r),
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 24.h),
          Text(
            'Select Time',
            style: textTheme.titleMedium?.copyWith(
              fontFamily: 'Urbanist',
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.white : const Color(0xFF001A51),
            ),
          ),
          SizedBox(height: 24.h),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: isDark
                        ? AppColors.inputTextColor.withValues(alpha: 0.3)
                        : const Color(0xFFDCE2E9),
                    width: 1.1.w,
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select Time for Service',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Urbanist',
                        color: isDark
                            ? AppColors.white
                            : const Color(0xFF001A51),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Expanded(child: Obx(() => _buildTimeGrid(context))),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20.r),
            child: Row(
              children: [
                Expanded(
                  child: Utils.primaryButton(
                    context: context,
                    title: 'Back',
                    backgroundColor: isDark
                        ? AppColors.backgroundColor
                        : const Color(0xFFF0F2F5),
                    textColor: isDark
                        ? Colors.white70
                        : const Color(0xFF717182),
                    onTap: () => Navigator.pop(context),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Utils.primaryButton(
                    context: context,
                    title: 'Save',
                    onTap: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }

  Widget _buildTimeGrid(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 2.2,
      ),
      itemCount: controller.timeSlots.length,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final time = controller.timeSlots[index];

        return Obx(() {
          final isSelected = controller.selectedTime.value == time;
          return GestureDetector(
            onTap: () => controller.selectTime(time),
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primaryColor : Colors.transparent,
                border: Border.all(
                  color: isSelected
                      ? Colors.transparent
                      : (isDark
                            ? AppColors.inputTextColor.withValues(alpha: 0.5)
                            : const Color(0xFFDCE2E9)),
                ),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                time,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isSelected
                      ? Colors.white
                      : (isDark
                            ? AppColors.inputTextColor
                            : const Color(0xFF717182)),
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  fontFamily: 'Urbanist',
                  fontSize: 13.sp,
                ),
              ),
            ),
          );
        });
      },
    );
  }
}
