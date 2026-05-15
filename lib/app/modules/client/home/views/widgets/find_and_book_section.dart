import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/constants/app_colors.dart';

class FindAndBookSection extends StatelessWidget {
  const FindAndBookSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      width: double.infinity,
      color: isDark ? AppColors.surfaceColor : Colors.white,
      child: Column(
        children: [
          //SizedBox(height: 8.h),
          Text(
            'Find and book best services',
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 32.sp,
              fontFamily: 'Urbanist',
              color: isDark ? AppColors.white : const Color(0xFF001A51),
            ),
          ),
          SizedBox(height: 2.h),
          //CustomSearchBar(),
          // SizedBox(height: 20.h,)
        ],
      ),
    );
  }
}
