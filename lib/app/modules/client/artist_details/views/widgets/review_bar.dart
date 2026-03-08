import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReviewBar extends StatelessWidget {
  final String label;
  final double percent;

  const ReviewBar({super.key, required this.label, required this.percent});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: Row(
        children: [
          Text(
            label,
            style: textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
              fontFamily: 'Urbanist',
              fontSize: 12.sp,
              color: isDark ? Colors.white : const Color(0xFF001A51),
            ),
          ),
          SizedBox(width: 4.w),
          Icon(Icons.star_rounded, color: Colors.amber, size: 14.r),
          SizedBox(width: 8.w),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final barWidth = constraints.maxWidth;
                return Stack(
                  children: [
                    Container(
                      width: barWidth,
                      height: 6.h,
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white12
                            : const Color(0xFFF0F2F5),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                    Container(
                      width: barWidth * percent,
                      height: 6.h,
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          SizedBox(width: 10.w),
          SizedBox(
            width: 35.w,
            child: Text(
              "${(percent * 100).round()}%",
              style: textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                fontFamily: 'Urbanist',
                fontSize: 12.sp,
                color: isDark ? Colors.white : const Color(0xFF001A51),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
