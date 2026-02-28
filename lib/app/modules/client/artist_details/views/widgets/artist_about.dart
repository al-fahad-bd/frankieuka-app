import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_colors.dart';

class ArtistAbout extends StatelessWidget {
  const ArtistAbout({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(20.r),
      width: double.infinity,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About Professional',
            style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                fontFamily: 'Urbanist',
                color: isDark ? AppColors.white : const Color(0xFF001A51)),
          ),
          SizedBox(
            height: 12.h,
          ),
          Text(
            'Professional barber with 8+ years of experience. Specializing in modern cuts and traditional styles.',
            style: textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                fontFamily: 'Urbanist',
                fontSize: 13.sp,
                color: isDark ? const Color(0xFFC4C4C7) : const Color(0xFF717182)),
          ),
          SizedBox(
            height: 24.h,
          ),
          ...List.generate(3, (index) {
            String title = index == 0 ? 'Response Time' : (index == 1 ? 'Location' : 'Experience');
            String value = index == 0 ? '~5 min' : (index == 1 ? 'San Francisco' : '8+ Years');
            IconData icon = index == 0 ? Icons.access_time : (index == 1 ? Icons.location_on_outlined : Icons.work_outline);
            
            return Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: Row(
                spacing: 12.w,
                children: [
                  Container(
                    width: 44.r,
                    height: 44.r,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDark ? AppColors.backgroundColor : const Color(0xFFF0F2F5)),
                    child: Icon(
                      icon,
                      color: isDark ? AppColors.inputTextColor : const Color(0xFF717182),
                      size: 20.r,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: textTheme.bodyLarge?.copyWith(
                            color: isDark ? AppColors.inputTextColor : const Color(0xFF717182),
                            fontFamily: 'Urbanist',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400),
                      ),
                      Text(
                        value,
                        style: textTheme.bodyLarge?.copyWith(
                            color: isDark ? AppColors.white : const Color(0xFF001A51),
                            fontFamily: 'Urbanist',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  )
                ],
              ),
            );
          })
        ],
      ),
    );
  }
}