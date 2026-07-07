import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/app/modules/client/artist_details/controllers/artist_details_controller.dart';
import 'package:lavishly/core/constants/app_colors.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class ArtistAbout extends StatelessWidget {
  const ArtistAbout({super.key, required this.controller});

  final ArtistDetailsController controller;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Obx(() {
      final infoItems = [
        _InfoItem(
          icon: Icons.work_outline,
          title: 'Experience',
          value: controller.experienceText,
        ),
        _InfoItem(
          icon: Icons.phone_android_outlined,
          title: 'Phone',
          value: _maskPhone(controller.artistPhone),
          onActionTap: () async {
            final phone = controller.artistPhone;
            if (phone.isNotEmpty && phone != 'N/A') {
              final Uri telUri = Uri(scheme: 'tel', path: phone);
              if (await canLaunchUrl(telUri)) {
                await launchUrl(telUri);
              } else {
                Get.snackbar('Error', 'Could not launch dialer');
              }
            }
          },
        ),
        _InfoItem(
          icon: Icons.calendar_today_outlined,
          title: 'Working Days',
          value: controller.workingDaysText,
        ),
        _InfoItem(
          icon: Icons.access_time,
          title: 'Working Hours',
          value: controller.workingHours,
        ),
      ];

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
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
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
                color: isDark ? AppColors.white : const Color(0xFF001A51),
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              controller.bio,
              style: textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                fontFamily: 'Urbanist',
                fontSize: 13.sp,
                color: isDark
                    ? const Color(0xFFC4C4C7)
                    : const Color(0xFF717182),
              ),
            ),
            SizedBox(height: 24.h),
            ...infoItems.map(
              (item) => Padding(
                padding: EdgeInsets.only(bottom: 16.h),
                child: Row(
                  spacing: 12.w,
                  children: [
                    Container(
                      width: 44.r,
                      height: 44.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDark
                            ? AppColors.backgroundColor
                            : const Color(0xFFF0F2F5),
                      ),
                      child: Icon(
                        item.icon,
                        color: isDark
                            ? AppColors.inputTextColor
                            : const Color(0xFF717182),
                        size: 20.r,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: textTheme.bodyLarge?.copyWith(
                              color: isDark
                                  ? AppColors.inputTextColor
                                  : const Color(0xFF717182),
                              fontFamily: 'Urbanist',
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            item.value,
                            style: textTheme.bodyLarge?.copyWith(
                              color: isDark
                                  ? AppColors.white
                                  : const Color(0xFF001A51),
                              fontFamily: 'Urbanist',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (item.onActionTap != null)
                      Container(
                        width: 36.r,
                        height: 36.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF00B2AE).withValues(alpha: 0.1),
                        ),
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          onPressed: item.onActionTap,
                          icon: Icon(
                            Icons.call,
                            color: const Color(0xFF00B2AE),
                            size: 18.r,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  String _maskPhone(String phone) {
    if (phone.isEmpty || phone == 'N/A') return phone;
    if (phone.length <= 4) {
      return '*' * phone.length;
    }
    final visiblePart = phone.substring(0, 4);
    final maskedPart = '*' * (phone.length - 4);
    return '$visiblePart$maskedPart';
  }
}

class _InfoItem {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback? onActionTap;
  const _InfoItem({
    required this.icon,
    required this.title,
    required this.value,
    this.onActionTap,
  });
}
