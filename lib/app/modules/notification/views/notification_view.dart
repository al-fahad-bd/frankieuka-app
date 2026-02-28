import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/constants/app_images.dart';

import 'package:get/get.dart';

import '../controllers/notification_controller.dart';

class NotificationView extends GetView<NotificationController> {
  const NotificationView({super.key});
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final notifications = [
      {
        'title': 'Successfully Complete 🎉',
        'desc': 'Your service is complete. We hope you enjoyed your experience!',
        'isRead': false,
      },
      {
        'title': 'Accept Booking 🤝',
        'desc': 'Your booking has been accepted by the professional.',
        'isRead': false,
      },
      {
        'title': 'Successfully Booked 👍',
        'desc': 'Your booking was successful! We look forward to serving you.',
        'isRead': true,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.surfaceColor : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDark ? AppColors.white : const Color(0xFF001A51),
          ),
          onPressed: () => Get.back(),
        ),
        title: const Text('Notification'),
        titleTextStyle: textTheme.bodyLarge?.copyWith(
          fontFamily: 'Urbanist',
          fontWeight: FontWeight.w700,
          fontSize: 18.sp,
          color: isDark ? AppColors.white : const Color(0xFF001A51),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: ListView.builder(
          itemCount: notifications.length,
          itemBuilder: (context, index) {
            final item = notifications[index];
            return Container(
              padding: EdgeInsets.all(16.r),
              margin: EdgeInsets.only(
                top: index == 0 ? 20.h : 0,
                bottom: 15.h,
              ),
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
                        ),
                      ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 60.w,
                    height: 60.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage(AppImages.makeupArtist),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                item['title'] as String,
                                style: textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Urbanist',
                                  fontSize: 16.sp,
                                  color: isDark
                                      ? AppColors.white
                                      : const Color(0xFF001A51),
                                ),
                              ),
                            ),
                            if (!(item['isRead'] as bool))
                              Container(
                                width: 10.w,
                                height: 10.h,
                                margin: EdgeInsets.only(left: 8.w),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF00B2AE),
                                ),
                              )
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          item['desc'] as String,
                          style: textTheme.bodySmall?.copyWith(
                            fontSize: 13.sp,
                            fontFamily: 'Urbanist',
                            color: isDark
                                ? AppColors.textColorWhite.withOpacity(0.7)
                                : const Color(0xFF717182),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
