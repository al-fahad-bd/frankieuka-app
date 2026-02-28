import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_icons.dart';

class TotalServicePriceCard extends StatelessWidget {
  const TotalServicePriceCard({
    super.key,
    required this.textTheme,
  });

  final TextStyle? textTheme;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeText = Theme.of(context).textTheme.bodyLarge;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Service',
              style: themeText?.copyWith(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w700,
                fontFamily: 'Urbanist',
                fontSize: 16.sp,
              ),
            ),
            RichText(
              text: TextSpan(
                style: themeText?.copyWith(
                  fontFamily: 'Urbanist',
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                  color: isDark ? Colors.white : const Color(0xFF001A51),
                ),
                children: <TextSpan>[
                  const TextSpan(text: 'Total price: '),
                  TextSpan(
                    text: '\$140',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF00B2AE),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.all(16.r),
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
            children: List.generate(3, (index) {
              return Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.w,
                        children: [
                          ImageIcon(
                            const AssetImage(AppIcons.tickMark),
                            color: AppColors.primaryColor,
                            size: 20.r,
                          ),
                          Text(
                            'Haircut & style',
                            style: themeText?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: isDark ? AppColors.white : const Color(0xFF001A51),
                              fontFamily: 'Urbanist',
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 4.w,
                        children: [
                          Icon(
                            Icons.access_time,
                            color: isDark ? AppColors.inputTextColor : const Color(0xFF717182),
                            size: 14.r,
                          ),
                          Text(
                            '25 min',
                            style: themeText?.copyWith(
                              fontWeight: FontWeight.w500,
                              color: isDark ? AppColors.inputTextColor : const Color(0xFF717182),
                              fontFamily: 'Urbanist',
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '\$40',
                        style: themeText?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 16.sp,
                          color: AppColors.primaryColor,
                          fontFamily: 'Urbanist',
                        ),
                      ),
                    ],
                  ),
                  if (index != 2) ...[
                    SizedBox(height: 12.h),
                    Divider(
                      height: 1,
                      color: isDark
                          ? AppColors.inputTextColor.withOpacity(0.2)
                          : const Color(0xFFF0F2F5),
                    ),
                    SizedBox(height: 12.h),
                  ]
                ],
              );
            }),
          ),
        ),
      ],
    );
  }
}