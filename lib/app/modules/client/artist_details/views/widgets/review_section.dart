import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/artist_details/controllers/artist_details_controller.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/user_review_tile.dart';

import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/constants/app_images.dart';
import 'package:frankieuka/core/utils/utils.dart';

import 'rating_summery_card.dart';

class ReviewSection extends StatelessWidget {
  const ReviewSection({super.key, required this.controller});

  final ArtistDetailsController controller;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Write a review row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Write your Review',
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Urbanist',
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
                RatingBar.builder(
                  initialRating: 3,
                  minRating: 1,
                  direction: Axis.horizontal,
                  itemCount: 5,
                  itemPadding: const EdgeInsets.symmetric(horizontal: 0),
                  itemSize: 24.r,
                  itemBuilder: (context, _) =>
                      const Icon(Icons.star_rounded, color: Colors.amber),
                  onRatingUpdate: (rating) {},
                ),
              ],
            ),
            SizedBox(height: 16.h),

            // Review input row
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(3.r),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primaryColor),
                  ),
                  child: Container(
                    width: 40.r,
                    height: 40.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage(AppImages.makeupArtist),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Utils.customTextField(
                    context: context,
                    hintText: 'Leave your experience',
                    radius: 8.r,
                    textColor: isDark ? Colors.white : const Color(0xFF001A51),
                    filledColor: isDark ? AppColors.surfaceColor : Colors.white,
                    borderColor: isDark
                        ? Colors.transparent
                        : const Color(0xFFDCE2E9),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),

            Align(
              alignment: Alignment.centerRight,
              child: Utils.primaryButton(
                context: context,
                title: 'Post',
                width: 100.w,
                height: 38.h,
                fontSize: 14.sp,
              ),
            ),
            SizedBox(height: 24.h),

            // Rating summary with real data
            ReviewSummaryCard(controller: controller),
            SizedBox(height: 16.h),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 3,
              itemBuilder: (context, index) => const UserReviewTile(),
            ),
          ],
        ),
      ),
    );
  }
}
