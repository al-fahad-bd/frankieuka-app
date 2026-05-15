import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/notification_controller.dart';

class NotificationView extends GetView<NotificationController> {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.surfaceColor : Colors.white,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.surfaceColor : Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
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
      body: Obx(() {
        if (controller.isLoading.value && controller.notifications.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  controller.errorMessage.value,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(color: Colors.red),
                ),
                SizedBox(height: 16.h),
                ElevatedButton(
                  onPressed: () => controller.fetchNotifications(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (controller.notifications.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.notifications_off_outlined,
                  size: 64.r,
                  color: Colors.grey,
                ),
                SizedBox(height: 16.h),
                Text(
                  'No notifications yet',
                  style: textTheme.bodyLarge?.copyWith(
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.refreshNotifications,
          color: AppColors.primaryColor,
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            itemCount: controller.notifications.length,
            itemBuilder: (context, index) {
              final item = controller.notifications[index];
              return Container(
                padding: EdgeInsets.all(16.r),
                margin: EdgeInsets.only(bottom: 15.h),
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
                      width: 50.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primaryColor.withOpacity(0.1),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.notifications_active,
                          color: AppColors.primaryColor,
                          size: 24.r,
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
                                  item.title ?? 'No Title',
                                  style: textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    fontFamily: 'Urbanist',
                                    fontSize: 15.sp,
                                    color: isDark
                                        ? AppColors.white
                                        : const Color(0xFF001A51),
                                  ),
                                ),
                              ),
                              if (!(item.isRead ?? true))
                                Container(
                                  width: 8.w,
                                  height: 8.h,
                                  margin: EdgeInsets.only(left: 8.w),
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFF00B2AE),
                                  ),
                                ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            item.body ?? 'No Message',
                            style: textTheme.bodySmall?.copyWith(
                              fontSize: 13.sp,
                              fontFamily: 'Urbanist',
                              color: isDark
                                  ? AppColors.textColorWhite.withOpacity(0.7)
                                  : const Color(0xFF717182),
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            _formatDate(item.createdAt),
                            style: textTheme.labelSmall?.copyWith(
                              fontSize: 11.sp,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      }),
    );
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return '';
    try {
      final dateTime = DateTime.parse(dateStr).toLocal();
      return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
    } catch (e) {
      return dateStr;
    }
  }
}
