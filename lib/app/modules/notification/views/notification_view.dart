import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/app/modules/notification/model/get_notification.dart';
import 'package:lavishly/core/constants/app_colors.dart';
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
      backgroundColor: isDark
          ? AppColors.backgroundColor
          : const Color(0xFFF8F9FC),
      appBar: AppBar(
        backgroundColor: isDark
            ? AppColors.backgroundColor
            : const Color(0xFFF8F9FC),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark
                  ? Colors.white.withValues(alpha: 0.1)
                  : Colors.black.withValues(alpha: 0.05),
            ),
            child: Icon(
              Icons.arrow_back_rounded,
              size: 20.r,
              color: isDark ? AppColors.white : const Color(0xFF001A51),
            ),
          ),
          onPressed: () => Get.back(),
        ),
        title: Obx(() {
          final unread = controller.currentUnreadCount;
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Notifications',
                style: textTheme.bodyLarge?.copyWith(
                  fontFamily: 'Urbanist',
                  fontWeight: FontWeight.w700,
                  fontSize: 18.sp,
                  color: isDark ? AppColors.white : const Color(0xFF001A51),
                ),
              ),
              if (unread > 0) ...[
                SizedBox(width: 8.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00B2AE),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    '$unread',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ],
          );
        }),
        centerTitle: true,
        actions: [
          Obx(() {
            if (controller.isMarkingRead.value) {
              return Padding(
                padding: EdgeInsets.only(right: 16.w),
                child: SizedBox(
                  width: 20.r,
                  height: 20.r,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Color(0xFF00B2AE),
                  ),
                ),
              );
            }
            return IconButton(
              tooltip: 'Mark all as read',
              icon: Icon(
                Icons.done_all_rounded,
                color: isDark
                    ? AppColors.primaryColor
                    : const Color(0xFF00B2AE),
                size: 22.r,
              ),
              onPressed: () {
                if (controller.notifications.any((n) => !(n.isRead ?? false))) {
                  controller.markAllNotificationRead();
                }
              },
            );
          }),
          SizedBox(width: 4.w),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 8.h),
          // Filter tab chips (All / Unread)
          _buildFilterChips(context, isDark),
          SizedBox(height: 12.h),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value &&
                  controller.notifications.isEmpty) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  ),
                );
              }

              if (controller.errorMessage.isNotEmpty) {
                return _buildErrorState(context, isDark);
              }

              final displayList = controller.filteredNotifications;

              if (displayList.isEmpty) {
                return _buildEmptyState(context, isDark);
              }

              return RefreshIndicator(
                onRefresh: controller.refreshNotifications,
                color: AppColors.primaryColor,
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  itemCount: displayList.length,
                  itemBuilder: (context, index) {
                    final item = displayList[index];
                    return _buildNotificationCard(
                      context,
                      item: item,
                      isDark: isDark,
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  /// Segmented filter chips (All vs Unread)
  Widget _buildFilterChips(BuildContext context, bool isDark) {
    return Obx(() {
      final selected = controller.selectedFilterIndex.value;
      final unreadCount = controller.currentUnreadCount;

      return Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w),
        padding: EdgeInsets.all(4.r),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceColor : Colors.white,
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Row(
          children: [
            Expanded(
              child: _buildChipItem(
                label: 'All (${controller.notifications.length})',
                isSelected: selected == 0,
                isDark: isDark,
                onTap: () => controller.selectedFilterIndex.value = 0,
              ),
            ),
            Expanded(
              child: _buildChipItem(
                label: 'Unread ($unreadCount)',
                isSelected: selected == 1,
                isDark: isDark,
                onTap: () => controller.selectedFilterIndex.value = 1,
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildChipItem({
    required String label,
    required bool isSelected,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark ? const Color(0xFF1F3265) : AppColors.primaryColor)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontFamily: 'Urbanist',
              fontSize: 13.sp,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected
                  ? Colors.white
                  : (isDark
                      ? AppColors.white.withValues(alpha: 0.7)
                      : const Color(0xFF717182)),
            ),
          ),
        ),
      ),
    );
  }

  /// Notification Item Card Widget
  Widget _buildNotificationCard(
    BuildContext context, {
    required NotificationItem item,
    required bool isDark,
  }) {
    final isUnread = !(item.isRead ?? false);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            if (item.id != null && isUnread) {
              controller.markSingleNotificationRead(item.id!);
            }
          },
          borderRadius: BorderRadius.circular(16.r),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: EdgeInsets.all(14.r),
            decoration: BoxDecoration(
              color: isDark
                  ? (isUnread ? const Color(0xFF142044) : AppColors.surfaceColor)
                  : (isUnread
                      ? const Color(0xFFF0F9F8)
                      : Colors.white),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: isUnread
                    ? const Color(0xFF00B2AE).withValues(alpha: 0.3)
                    : (isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : const Color(0xFFEFEFEF)),
                width: isUnread ? 1.2 : 1.0,
              ),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: isUnread
                            ? const Color(0xFF00B2AE).withValues(alpha: 0.06)
                            : Colors.black.withValues(alpha: 0.03),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar / Icon
                _buildNotificationAvatar(item, isDark),
                SizedBox(width: 12.w),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              item.title ?? 'Notification',
                              style: textTheme.bodyLarge?.copyWith(
                                fontWeight:
                                    isUnread ? FontWeight.w800 : FontWeight.w600,
                                fontFamily: 'Urbanist',
                                fontSize: 14.sp,
                                color: isDark
                                    ? AppColors.white
                                    : const Color(0xFF001A51),
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            _formatRelativeDate(item.createdAt),
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontFamily: 'Urbanist',
                              fontWeight: FontWeight.w500,
                              color: isUnread
                                  ? const Color(0xFF00B2AE)
                                  : (isDark
                                      ? Colors.white54
                                      : const Color(0xFF9E9E9E)),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        item.body ?? '',
                        style: textTheme.bodySmall?.copyWith(
                          fontSize: 13.sp,
                          fontFamily: 'Urbanist',
                          height: 1.35,
                          color: isDark
                              ? AppColors.white.withValues(alpha: 0.75)
                              : const Color(0xFF616161),
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (isUnread) ...[
                  SizedBox(width: 6.w),
                  Container(
                    width: 8.r,
                    height: 8.r,
                    margin: EdgeInsets.only(top: 4.h),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF00B2AE),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Avatar Widget (Sender Profile Image or Contextual Icon)
  Widget _buildNotificationAvatar(NotificationItem item, bool isDark) {
    final profileImg = item.sender?.profileImage;

    if (profileImg != null && profileImg.isNotEmpty) {
      return Container(
        width: 44.r,
        height: 44.r,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color(0xFF00B2AE).withValues(alpha: 0.3),
            width: 1.5,
          ),
          image: DecorationImage(
            image: NetworkImage(profileImg),
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    // Contextual icon based on title/body
    IconData icon = Icons.notifications_active_rounded;
    Color iconBg = const Color(0xFF00B2AE).withValues(alpha: 0.12);
    Color iconColor = const Color(0xFF00B2AE);

    final titleLower = (item.title ?? '').toLowerCase();
    if (titleLower.contains('booking') || titleLower.contains('appointment')) {
      icon = Icons.calendar_today_rounded;
      iconBg = const Color(0xFFCCA76A).withValues(alpha: 0.15);
      iconColor = const Color(0xFFCCA76A);
    } else if (titleLower.contains('payment') || titleLower.contains('paid')) {
      icon = Icons.account_balance_wallet_rounded;
      iconBg = const Color(0xFF00C950).withValues(alpha: 0.15);
      iconColor = const Color(0xFF00C950);
    } else if (titleLower.contains('review') || titleLower.contains('rating')) {
      icon = Icons.star_rounded;
      iconBg = const Color(0xFFFF9F43).withValues(alpha: 0.15);
      iconColor = const Color(0xFFFF9F43);
    }

    return Container(
      width: 44.r,
      height: 44.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: iconBg,
      ),
      child: Center(
        child: Icon(
          icon,
          color: iconColor,
          size: 22.r,
        ),
      ),
    );
  }

  /// Empty State Widget
  Widget _buildEmptyState(BuildContext context, bool isDark) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF00B2AE).withValues(alpha: 0.08),
              ),
              child: Icon(
                Icons.notifications_off_outlined,
                size: 56.r,
                color: const Color(0xFF00B2AE),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'All Caught Up!',
              style: textTheme.titleMedium?.copyWith(
                fontFamily: 'Urbanist',
                fontWeight: FontWeight.w700,
                fontSize: 18.sp,
                color: isDark ? AppColors.white : const Color(0xFF001A51),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'You have no new notifications right now. Check back later for updates on your bookings.',
              textAlign: TextAlign.center,
              style: textTheme.bodySmall?.copyWith(
                fontFamily: 'Urbanist',
                fontSize: 13.sp,
                height: 1.4,
                color: isDark
                    ? AppColors.white.withValues(alpha: 0.6)
                    : const Color(0xFF717182),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Error State Widget
  Widget _buildErrorState(BuildContext context, bool isDark) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 48.r,
              color: Colors.redAccent,
            ),
            SizedBox(height: 16.h),
            Text(
              controller.errorMessage.value,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                fontFamily: 'Urbanist',
                color: isDark ? AppColors.white : const Color(0xFF001A51),
              ),
            ),
            SizedBox(height: 20.h),
            ElevatedButton.icon(
              onPressed: () => controller.fetchNotifications(),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.r),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Relative date formatter ("Just now", "5m ago", "2h ago", "Yesterday", or "dd MMM")
  String _formatRelativeDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return '';
    try {
      final dateTime = DateTime.parse(dateStr).toLocal();
      final now = DateTime.now();
      final difference = now.difference(dateTime);

      if (difference.inMinutes < 1) {
        return 'Just now';
      } else if (difference.inMinutes < 60) {
        return '${difference.inMinutes}m ago';
      } else if (difference.inHours < 24) {
        return '${difference.inHours}h ago';
      } else if (difference.inDays == 1) {
        return 'Yesterday';
      } else if (difference.inDays < 7) {
        return '${difference.inDays}d ago';
      } else {
        return DateFormat('dd MMM').format(dateTime);
      }
    } catch (e) {
      return dateStr;
    }
  }
}
