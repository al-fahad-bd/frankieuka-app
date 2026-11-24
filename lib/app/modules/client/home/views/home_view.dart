import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/app/modules/client/home/views/widgets/artist_section.dart';
import 'package:lavishly/app/modules/client/home/views/widgets/find_and_book_section.dart';
import 'package:lavishly/app/modules/client/home/views/widgets/location_search_sheet.dart';
import 'package:lavishly/app/modules/client/home/views/widgets/top_categories_section.dart';
import 'package:lavishly/app/routes/app_pages.dart';
import 'package:lavishly/core/constants/app_colors.dart';
import 'package:get/get.dart';
import '../../../../../core/constants/app_icons.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.surfaceColor : Colors.white,
      appBar: AppBar(
        toolbarHeight: 90.h,
        scrolledUnderElevation: 0,
        backgroundColor: isDark ? AppColors.surfaceColor : Colors.white,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text(
            //   'Your location',
            //   style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            //     fontWeight: FontWeight.w400,
            //     color: isDark
            //         ? AppColors.inputTextColor
            //         : const Color(0xFF717182),
            //   ),
            // ),
            // SizedBox(height: 6.h),
            GestureDetector(
              // Tap to search/change location (any address, not only GPS).
              onTap: LocationSearchSheet.show,
              child: Obx(
                () => Row(
                  spacing: 6.w,
                  children: [
                    Image.asset(
                      AppIcons.locationFilled,
                      width: 20.w,
                      height: 20.h,
                      color: isDark ? null : const Color(0xFFCCA76A),
                    ),
                    Flexible(
                      child: Text(
                        controller.currentLocation.value,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF001A51),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (controller.isLoadingLocation.value)
                      SizedBox(
                        width: 16.w,
                        height: 16.h,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primaryColor,
                        ),
                      )
                    else
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 20.r,
                        color: isDark ? Colors.white : const Color(0xFF001A51),
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              "Client",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 18.sp,
                color: isDark ? Colors.white : const Color(0xFF001A51),
              ),
            ),
            //SizedBox(height: 6.h),
          ],
        ),
        actions: [
          _buildAppBarIcon(
            context: context,
            iconPath: AppIcons.notification,
            isDark: isDark,
            onTap: () => Get.toNamed(Routes.NOTIFICATION),
          ),
          SizedBox(width: 12.w),
        ],
      ),
      // AI Assistant: small chat icon in the corner (replaces the old
      // centre AI button, which is now "Book Now").
      floatingActionButton: FloatingActionButton.small(
        heroTag: 'home_ai_chat',
        tooltip: 'AI Assistant',
        backgroundColor: AppColors.primaryColor,
        elevation: 3,
        shape: const CircleBorder(),
        onPressed: () => Get.toNamed(Routes.CHATBOT),
        child: Image.asset(
          AppIcons.aiChat,
          width: 20.r,
          height: 20.r,
          color: Colors.white,
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () => controller.onRefresh(),
        color: AppColors.primaryColor,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FindAndBookSection(),
              SizedBox(height: 8.h),
              TopCategoriesSection(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [ArtistSection()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBarIcon({
    required BuildContext context,
    required String iconPath,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.r,
        height: 40.r,
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.white,
          border: isDark ? null : Border.all(color: Colors.grey[200]!),
        ),
        child: Image.asset(
          iconPath,
          color: isDark ? Colors.white : const Color(0xFF001A51),
        ),
      ),
    );
  }
}
