import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/artist_details/controllers/artist_details_controller.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/user_review_tile.dart';
import 'package:get/get.dart';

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
                Obx(
                  () => RatingBar.builder(
                    initialRating: controller.selectedReviewRating.value,
                    minRating: 1,
                    direction: Axis.horizontal,
                    itemCount: 5,
                    itemPadding: const EdgeInsets.symmetric(horizontal: 0),
                    itemSize: 24.r,
                    itemBuilder: (context, _) =>
                        const Icon(Icons.star_rounded, color: Colors.amber),
                    onRatingUpdate: (rating) {
                      controller.selectedReviewRating.value = rating;
                    },
                  ),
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
                        image: controller.artistProfileImage != null
                            ? NetworkImage(controller.artistProfileImage!)
                                as ImageProvider
                            : AssetImage(AppImages.makeupArtist),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Utils.customTextField(
                    context: context,
                    controller: controller.reviewCommentController,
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
              child: Obx(
                () => Utils.primaryButton(
                  context: context,
                  title: controller.isLoading.value ? null : 'Post',
                  child: controller.isLoading.value
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2),
                        )
                      : null,
                  onTap: controller.isLoading.value
                      ? null
                      : () => controller.postReview(),
                  width: 100.w,
                  height: 38.h,
                  fontSize: 14.sp,
                ),
              ),
            ),
            SizedBox(height: 24.h),

            // Rating summary with real data
            ReviewSummaryCard(controller: controller),
            SizedBox(height: 16.h),

            Obx(() {
              if (controller.reviews.isEmpty) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: Text(
                      'No reviews yet. Be the first to review!',
                      style: textTheme.bodyMedium?.copyWith(
                        color: isDark ? Colors.white70 : Colors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                );
              }
              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.reviews.length,
                itemBuilder: (context, index) => UserReviewTile(
                  review: controller.reviews[index],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
