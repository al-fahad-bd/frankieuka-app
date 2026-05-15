import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../model/my_review_model.dart';

class MyReviewTile extends StatelessWidget {
  final Data review;
  const MyReviewTile({
    super.key,
    required this.review,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.r),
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
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48.r,
                height: 48.r,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    image: DecorationImage(
                        image: review.reviewer?.profileImage != null
                            ? NetworkImage(review.reviewer!.profileImage!)
                                as ImageProvider
                            : AssetImage(AppImages.makeupArtist),
                        fit: BoxFit.cover)),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.reviewer?.name ?? 'Anonymous User',
                      style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Urbanist',
                          color: isDark
                              ? AppColors.white
                              : const Color(0xFF001A51)),
                    ),
                    SizedBox(height: 4.h),
                    RatingBar.builder(
                      initialRating: (review.rating ?? 0).toDouble(),
                      minRating: 1,
                      ignoreGestures: true,
                      direction: Axis.horizontal,
                      itemCount: 5,
                      itemSize: 14.r,
                      itemBuilder: (context, _) => const Icon(
                        Icons.star_rounded,
                        color: Colors.amber,
                      ),
                      onRatingUpdate: (rating) {},
                    ),
                  ],
                ),
              ),
              Text(
                review.createdAt != null
                    ? DateFormat('dd MMM, yyyy')
                        .format(DateTime.parse(review.createdAt!))
                    : '',
                style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Urbanist',
                    color: isDark
                        ? AppColors.inputTextColor
                        : const Color(0xFF717182)),
              )
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            review.comment ?? '',
            style: textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                fontFamily: 'Urbanist',
                fontSize: 13.sp,
                color: isDark ? AppColors.white : const Color(0xFF717182)),
          )
        ],
      ),
    );
  }
}
