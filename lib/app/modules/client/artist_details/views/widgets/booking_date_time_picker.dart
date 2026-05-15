import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/artist_details/controllers/artist_details_controller.dart';

import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/constants/app_icons.dart';
import 'package:get/get.dart';

import 'custom_calender.dart';

class BookingDateTimePicker extends StatelessWidget {
  BookingDateTimePicker({super.key});

  final ArtistDetailsController controller = Get.find<ArtistDetailsController>();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w700,
          fontFamily: 'Urbanist',
          fontSize: 16.sp,
          color: AppColors.primaryColor,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Select Date',
                    style: textTheme,
                  ),
                  SizedBox(height: 12.h),
                  Obx(() => _buildDateField(context, isDark)),
                ],
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Time',
                    style: textTheme,
                  ),
                  SizedBox(height: 12.h),
                  Obx(() => _buildTimeField(context, isDark)),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDateField(BuildContext context, bool isDark) {
    return InkWell(
      onTap: () => _showDatePicker(context),
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceColor : Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                controller.getFormattedDate(),
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Urbanist',
                    fontSize: 13.sp,
                    color: isDark ? AppColors.white : const Color(0xFF001A51)),
              ),
            ),
            ImageIcon(
              const AssetImage(AppIcons.calender),
              color: isDark ? AppColors.white : const Color(0xFF717182),
              size: 20.r,
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTimeField(BuildContext context, bool isDark) {
    return InkWell(
      onTap: () => _showTimePicker(context),
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceColor : Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
        ),
        child: Row(
          children: [
            Icon(
              Icons.access_time,
              color: isDark ? AppColors.white : const Color(0xFF717182),
              size: 20.r,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                controller.getFormattedTime(),
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Urbanist',
                    fontSize: 13.sp,
                    color: isDark ? AppColors.white : const Color(0xFF001A51)),
              ),
            ),
            Icon(
              Icons.arrow_drop_down_outlined,
              color: isDark ? AppColors.white : const Color(0xFF717182),
              size: 24.r,
            ),
          ],
        ),
      ),
    );
  }

  void _showDatePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => CustomCalender(controller: controller),
    );
  }

  Future<void> _showTimePicker(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primaryColor,
              onPrimary: Colors.white,
              onSurface: AppColors.primaryColor,
              surface: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.surfaceColor
                  : Colors.white,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primaryColor,
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Urbanist',
                ),
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final formattedTime = picked.format(context);
      controller.selectTime(formattedTime);
    }
  }
}



