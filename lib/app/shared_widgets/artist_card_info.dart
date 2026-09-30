import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_icons.dart';
import '../modules/client/home/views/widgets/price_tile.dart';

class ArtistCardInfo extends StatelessWidget {
  final String? name;
  final String? profession;
  final double? rating;
  final String? distance;
  final String? price;
  final String? currency;
  final bool? isVerified;
  final bool? hasPortfolio;

  const ArtistCardInfo({
    super.key,
    this.name,
    this.profession,
    this.rating,
    this.distance,
    this.price,
    this.currency,
    this.isVerified,
    this.hasPortfolio,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final shouldShowBadge = (isVerified ?? false) && (hasPortfolio ?? true);

    return Padding(
      padding: EdgeInsets.all(15.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 8.w,
            children: [
              Expanded(
                child: Text(
                  name ?? 'Unknown Artist',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontFamily: 'Urbanist',
                    fontWeight: FontWeight.w700,
                    color: isDark ? AppColors.white : const Color(0xFF001A51),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (shouldShowBadge)
                Image.asset(AppIcons.verifiedBadge, width: 20.r, height: 20.r),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Profession
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: 4.w,
                      children: [
                        Icon(
                          Icons.business_center_outlined,
                          size: 14.r,
                          color: const Color(0xFF00B2AE),
                        ),
                        Expanded(
                          child: Text(
                            'Profession',
                            style: textTheme.bodySmall?.copyWith(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w500,
                              color: isDark
                                  ? AppColors.white.withValues(alpha: 0.7)
                                  : const Color(0xFF717182),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      profession ?? 'No specialization',
                      style: textTheme.bodyLarge?.copyWith(
                        fontSize: 13.sp,
                        color: isDark
                            ? AppColors.white
                            : const Color(0xFF001A51),
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              // Container(
              //   width: 1.w,
              //   height: 30.h,
              //   margin: EdgeInsets.symmetric(horizontal: 10.w),
              //   color: isDark
              //       ? AppColors.textColorWhite.withOpacity(0.2)
              //       : Colors.grey[300],
              // ),
              // // Distance
              // Expanded(
              //   child: buildInfoItem(
              //     textTheme: textTheme,
              //     isDark: isDark,
              //     title: 'Distance',
              //     value: distance ?? "1.5 mi",
              //     icon: Icons.location_on_outlined,
              //     iconColor: const Color(0xFFE94E8E),
              //   ),
              // ),
              Container(
                width: 1.w,
                height: 30.h,
                margin: EdgeInsets.symmetric(horizontal: 10.w),
                color: isDark
                    ? AppColors.textColorWhite.withValues(alpha: 0.2)
                    : Colors.grey[300],
              ),
              // Rating
              Expanded(
                child: buildInfoItem(
                  textTheme: textTheme,
                  isDark: isDark,
                  title: 'Rating',
                  value: rating != null ? rating!.toStringAsFixed(1) : "1.0",
                  icon: Icons.star,
                  iconColor: const Color(0xFFFFBC4D),
                ),
              ),
              SizedBox(width: 5.w),
              PriceTile(price: price ?? "0"),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildInfoItem({
    required TextTheme textTheme,
    required bool isDark,
    String? title,
    String? value,
    IconData? icon,
    Color? iconColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: 4.w,
          children: [
            Icon(icon, size: 14.r, color: iconColor ?? AppColors.appRed),
            Expanded(
              child: Text(
                title ?? '',
                style: textTheme.bodySmall?.copyWith(
                  fontSize: 10.sp,
                  color: isDark
                      ? AppColors.white.withValues(alpha: 0.7)
                      : const Color(0xFF717182),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          value ?? '',
          style: textTheme.bodyLarge?.copyWith(
            fontSize: 13.sp,
            color: isDark ? AppColors.white : const Color(0xFF001A51),
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
