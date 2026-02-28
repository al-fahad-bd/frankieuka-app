import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/review_bar.dart';
import 'package:frankieuka/core/constants/app_colors.dart';

class ReviewSummaryCard extends StatelessWidget {
  const ReviewSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.all(20.r),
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Section
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "4.9",
                  style: textTheme.headlineLarge?.copyWith(
                      color: isDark ? AppColors.white : const Color(0xFF001A51),
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Urbanist',
                      fontSize: 36.sp),
                ),
                SizedBox(height: 4.h),
                RatingBar.builder(
                  initialRating: 5,
                  minRating: 1,
                  ignoreGestures: true,
                  direction: Axis.horizontal,
                  itemCount: 5,
                  itemPadding: const EdgeInsets.symmetric(horizontal: 0),
                  itemSize: 18.r,
                  itemBuilder: (context, _) => const Icon(
                    Icons.star_rounded,
                    color: Colors.amber,
                  ),
                  onRatingUpdate: (rating) {},
                ),
                SizedBox(height: 8.h),
                Text(
                  "234 reviews",
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Urbanist',
                    fontSize: 12.sp,
                    color: isDark ? Colors.white70 : const Color(0xFF717182),
                  ),
                )
              ],
            ),
          ),

          // Right Section
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                ReviewBar(label: "5", percent: 0.85),
                ReviewBar(label: "4", percent: 0.12),
                ReviewBar(label: "3", percent: 0.03),
                ReviewBar(label: "2", percent: 0.03),
                ReviewBar(label: "1", percent: 0.03),
              ],
            ),
          )
        ],
      ),
    );
  }
}


