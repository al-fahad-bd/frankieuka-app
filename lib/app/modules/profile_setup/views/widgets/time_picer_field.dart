import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_colors.dart';

class TimePickerField extends StatelessWidget {
  final String title;
  final String selectedTime;
  final List<String> timeOptions;
  final Function(String) onSelected;

  const TimePickerField({
    super.key,
    required this.title,
    required this.selectedTime,
    required this.timeOptions,
    required this.onSelected,
  });

  void _showTimeSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Color(0xFFFFFFFF),
      shape:  RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22.h)),
      ),
      constraints: BoxConstraints(
        maxHeight: 500.h, // 👈 sheet height
      ),
      builder: (_) {
        return Column(
          children: [
            // Drag Handle
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 8),
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ),

            // Title
            Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            Divider(height: 1.h,color: AppColors.inputTextColor,),

            // Time List
            Expanded(
              child: ListView.builder(
                itemCount: timeOptions.length,
                itemBuilder: (context, index) {
                  final time = timeOptions[index];
                  final isSelected = time == selectedTime;

                  return ListTile(
                    dense: true,
                    leading: Icon(
                      Icons.access_time,
                      size: 28.r,
                      color: isSelected
                          ? AppColors.primaryColor
                          : AppColors.inputTextColor,
                    ),
                    title: Text(
                      time,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: isSelected
                            ? AppColors.primaryColor
                            : AppColors.inputTextColor,
                        fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      onSelected(time);
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8.r),
      onTap: () => _showTimeSheet(context),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: AppColors.inputTextColor,
            width: 1.w,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.r, vertical: 14.h),
        child: Row(
          children: [
            const Icon(
              Icons.access_time,
              color: AppColors.inputTextColor,
            ),
            8.w.horizontalSpace,
            Expanded(
              child: Text(
                selectedTime,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.inputTextColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down,
              color: AppColors.inputTextColor,
            ),
          ],
        ),
      ),
    );
  }
}