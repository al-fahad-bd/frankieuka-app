
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_colors.dart';

class DayButton extends StatelessWidget {
  final String day;
  final bool isSelected;
  final VoidCallback onTap;

  const DayButton({
    super.key,
    required this.day,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.bodyLarge;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          //color: AppColors.surfaceColor,
          color: const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(4.r),
          border: Border.all(
            color: isSelected ?AppColors.primaryColor : Colors.transparent,
            width: 1.w,
          ),
        ),
        child: Padding(
          padding:  EdgeInsets.all(10.r),
          child: Row(
            children: [
              Container(
                alignment: Alignment.center,
                width: 24.w,
                height: 20.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6.r),
                  border: Border.all(
                    color: isSelected ? AppColors.primaryColor : AppColors.subTitleColor,
                    width: 1.5,
                  ),
                ),
                child: isSelected
                    ? const Icon(
                  Icons.check,
                  size: 16,
                  color: AppColors.primaryColor,
                )
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  day,
                  style: textTheme?.copyWith(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.inputTextColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}