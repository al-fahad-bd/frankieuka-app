import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/Professionals/homeScreen/controllers/home_screen_controller.dart';
import 'package:frankieuka/app/modules/parent_screen/controllers/parent_screen_controller.dart';
import 'package:frankieuka/app/routes/app_pages.dart';
import 'package:get/get.dart';

class HomeHeaderWidget extends StatelessWidget {
  const HomeHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final controller = Get.find<HomeScreenController>();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F3265) : Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            /// ===============================
            /// Top Bar
            /// ===============================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildProfile(context, controller),

                const Text(
                  'Lavishly',
                  style: TextStyle(
                    color: Color(0xFFCCA76A),
                    fontSize: 40,
                    fontFamily: 'Black sans',
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.50,
                  ),
                ),

                Row(
                  children: [
                    //_buildThemeToggle(),
                    const SizedBox(width: 8),
                    _buildNotification(),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// ===============================
            /// Welcome Text
            /// ===============================
            Row(
              children: [
                Text(
                  'Welcome back,',
                  style: TextStyle(
                    color: isDark
                        ? const Color(0xFFE2E2E3)
                        : const Color(0xFF717182),
                    fontSize: 18.sp,
                    fontFamily: 'Urbanist',
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.50,
                  ),
                ),
                SizedBox(width: 4.w),
                Text(
                  '(Stylist)',
                  style: TextStyle(
                    color: isDark
                        ? const Color(0xFFE2E2E3)
                        : const Color(0xFF717182),
                    fontSize: 14.sp,
                    fontFamily: 'Urbanist',
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.50,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.h),
            Obx(
              () => Text(
                controller.myProfile.value?.data?.name ?? 'Loading...',
                style: TextStyle(
                  color: isDark ? Colors.white : const Color(0xFF001A51),
                  fontSize: 24.sp,
                  fontFamily: 'Urbanist',
                  fontWeight: FontWeight.w600,
                  height: 1.20,
                ),
              ),
            ),
            SizedBox(height: 6.h),

            /// ===============================
            /// Status
            /// ===============================
            Row(
              children: [
                Container(
                  width: 10.w,
                  height: 10.h,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00C950),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 6.w),
                Text(
                  'Available for bookings',
                  style: TextStyle(
                    color: Color(0xFF00C950),
                    fontSize: 12.sp,
                    fontFamily: 'Urbanist',
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.50,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// ===============================
  /// Profile (Clickable)
  /// ===============================
  Widget _buildProfile(BuildContext context, HomeScreenController controller) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () {
        Get.find<ParentScreenController>().changeIndex(3);
      },
      child: Container(
        width: 50.w,
        height: 45.h,
        decoration: BoxDecoration(
          color: isDark ? const Color(0x33323446) : Colors.white,
          border: Border.all(
            color: isDark ? const Color(0xFF323446) : const Color(0xFFE2E2E3),
          ),
          borderRadius: BorderRadius.circular(31.r),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(31.r),
          child: Obx(() {
            final profileImage = controller.myProfile.value?.data?.profileImage;
            if (profileImage != null && profileImage.isNotEmpty) {
              return Image.network(
                profileImage,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Image.asset(
                  'assets/icons/profilepro.png',
                  fit: BoxFit.cover,
                ),
              );
            } else {
              return Image.asset(
                'assets/icons/profilepro.png',
                fit: BoxFit.cover,
              );
            }
          }),
        ),
      ),
    );
  }

  // Widget _buildThemeToggle() {
  //   return GestureDetector(
  //     onTap: () {
  //       ThemeService().switchTheme();
  //     },
  //     child: Builder(
  //       builder: (context) {
  //         final isDark = Theme.of(context).brightness == Brightness.dark;
  //         return Container(
  //           padding: const EdgeInsets.all(10),
  //           decoration: BoxDecoration(
  //             color: isDark ? const Color(0x33323446) : Colors.white,
  //             border: Border.all(
  //               color: isDark
  //                   ? const Color(0xFF323446)
  //                   : const Color(0xFFE2E2E3),
  //             ),
  //             borderRadius: BorderRadius.circular(31),
  //           ),
  //           child: Icon(
  //             Get.isDarkMode
  //                 ? Icons.light_mode_outlined
  //                 : Icons.dark_mode_outlined,
  //             size: 24,
  //             color: isDark ? Colors.white : const Color(0xFF001A51),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }

  /// ===============================
  /// Notification
  /// ===============================
  Widget _buildNotification() {
    return Builder(
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return GestureDetector(
          onTap: () {
            Get.toNamed(Routes.NOTIFICATION);
          },
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isDark ? const Color(0x33323446) : Colors.white,
              border: Border.all(
                color: isDark
                    ? const Color(0xFF323446)
                    : const Color(0xFFE2E2E3),
              ),
              borderRadius: BorderRadius.circular(31),
            ),
            child: Image.asset(
              'assets/icons/notificationpro.png',
              width: 24.w,
              height: 20.h,
              color: isDark ? Colors.white : const Color(0xFF001A51),
            ),
          ),
        );
      },
    );
  }
}
