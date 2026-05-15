import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/artist_details/controllers/artist_details_controller.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/review_bar.dart';
import 'package:get/get.dart';
import 'package:frankieuka/core/constants/app_colors.dart';

class ReviewSummaryCard extends StatelessWidget {
  const ReviewSummaryCard({super.key, required this.controller});

  final ArtistDetailsController controller;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Obx(() {
      final distribution = controller.ratingDistribution;

      return Container(
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceColor : Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left — overall score
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    controller.artistRating.toStringAsFixed(1),
                    style: textTheme.headlineLarge?.copyWith(
                      color: isDark ? AppColors.white : const Color(0xFF001A51),
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Urbanist',
                      fontSize: 36.sp,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  RatingBar.builder(
                    initialRating: controller.artistRating.clamp(0, 5),
                    minRating: 1,
                    ignoreGestures: true,
                    direction: Axis.horizontal,
                    itemCount: 5,
                    itemPadding: const EdgeInsets.symmetric(horizontal: 0),
                    itemSize: 18.r,
                    itemBuilder: (context, _) =>
                        const Icon(Icons.star_rounded, color: Colors.amber),
                    onRatingUpdate: (_) {},
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    '${controller.totalReviews} reviews',
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Urbanist',
                      fontSize: 12.sp,
                      color: isDark ? Colors.white70 : const Color(0xFF717182),
                    ),
                  ),
                ],
              ),
            ),

            // Right — bar breakdown
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ReviewBar(label: "5", percent: distribution[5] ?? 0.0),
                  ReviewBar(label: "4", percent: distribution[4] ?? 0.0),
                  ReviewBar(label: "3", percent: distribution[3] ?? 0.0),
                  ReviewBar(label: "2", percent: distribution[2] ?? 0.0),
                  ReviewBar(label: "1", percent: distribution[1] ?? 0.0),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
