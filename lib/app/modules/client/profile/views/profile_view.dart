import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/app/routes/app_pages.dart';
import 'package:lavishly/app/shared_widgets/custom_alert_dialog.dart';
import 'package:lavishly/app/shared_widgets/logout_alert_dialog.dart';
import 'package:lavishly/core/constants/app_colors.dart';
import 'package:lavishly/core/utils/support_links.dart';
import 'package:lavishly/core/utils/utils.dart';
import '../controllers/profile_controller.dart';
import 'package:get/get.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: isDark ? AppColors.surfaceColor : Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header Section
            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF001235) : Colors.white,
                gradient: isDark
                    ? const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF001A51), Color(0xFF000C2B)],
                      )
                    : null,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 24.h,
                  ),
                  child: Obx(() {
                    final client =
                        controller.homeController.clientData.value?.data;
                    return Row(
                      children: [
                        // Profile Image with premium border
                        Container(
                          width: 86.w,
                          height: 86.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.primaryColor.withValues(
                                alpha: 0.4,
                              ),
                              width: 2.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryColor.withValues(
                                  alpha: 0.2,
                                ),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(3.r),
                            child: ClipOval(
                              child:
                                  (client?.profileImage == null ||
                                      client!.profileImage!.isEmpty)
                                  ? const Icon(
                                      Icons.person,
                                      color: AppColors.primaryColor,
                                      size: 40,
                                    )
                                  : Image.network(
                                      client.profileImage!,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                      errorBuilder: (_, __, ___) => const Icon(
                                        Icons.person,
                                        color: AppColors.primaryColor,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                        SizedBox(width: 20.w),
                        // Name & Email Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                client?.name ?? 'XYZ',
                                style: textTheme.headlineSmall?.copyWith(
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.w800,
                                  fontFamily: 'Urbanist',
                                  letterSpacing: -0.5,
                                  color: isDark
                                      ? Colors.white
                                      : const Color(0xFF001A51),
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                client?.email ?? 'xyz@gmail.com',
                                style: textTheme.bodyMedium?.copyWith(
                                  fontSize: 14.sp,
                                  fontFamily: 'Urbanist',
                                  fontWeight: FontWeight.w500,
                                  color: isDark
                                      ? Colors.white.withValues(alpha: 0.6)
                                      : const Color(0xFF717182),
                                ),
                              ),
                              SizedBox(height: 14.h),
                              // Edit Profile Button
                              Utils.primaryButton(
                                context: context,
                                onTap: () {
                                  Get.toNamed(Routes.EDIT_PROFILE);
                                },
                                width: 140.w,
                                height: 36.h,
                                radius: 10.r,
                                backgroundColor: AppColors.primaryColor,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.edit_outlined,
                                      size: 14.r,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 6.w),
                                    Text(
                                      'Edit Profile',
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w700,
                                        fontFamily: 'Urbanist',
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
            // Settings List
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              child: Column(
                children: [
                  _buildSettingItem(
                    context: context,
                    icon: Icons.favorite_outline,
                    title: 'Favorite stylists',
                    onTap: () {
                      Get.toNamed(Routes.FRIEND_LIST);
                    },
                  ),
                  Divider(
                    color: isDark ? Colors.white10 : const Color(0xFFF0F2F5),
                    height: 1,
                  ),
                  _buildSettingItem(
                    context: context,
                    icon: Icons.credit_card,
                    title: 'Card Add',
                    onTap: () {
                      Get.toNamed(Routes.CARD_ADD);
                    },
                  ),
                  Divider(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : const Color(0xFFF0F2F5),
                    height: 1,
                  ),
                  _buildSettingItem(
                    context: context,
                    icon: Icons.key_outlined,
                    title: 'Change password',
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => ReusableAlertDialog(
                          title: 'Change Password',
                          textFields: [
                            TextFieldConfig(
                              hintText: 'Enter current password',
                              obscureText: true,
                            ),
                            TextFieldConfig(
                              hintText: 'Enter new password',
                              obscureText: true,
                            ),
                            TextFieldConfig(
                              hintText: 'Confirm new password',
                              obscureText: true,
                            ),
                          ],
                          saveButtonLabel: 'Update',
                          onSave: (values) {
                            if (values[1] != values[2]) {
                              Get.snackbar('Error', 'Passwords do not match');
                              return;
                            }
                            controller.changePassword(values[0], values[1]);
                          },
                          onCancel: () {},
                        ),
                      );
                    },
                  ),
                  // Divider(
                  //   color: isDark ? Colors.white10 : const Color(0xFFF0F2F5),
                  //   height: 1,
                  // ),
                  // // Notification Preferences with Toggle
                  // Padding(
                  //   padding: EdgeInsets.symmetric(vertical: 12.h),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       Expanded(
                  //         child: Row(
                  //           children: [
                  //             Utils.gradientCircularIcon(
                  //               icon: Icons.notifications_none_rounded,
                  //               iconColor: AppColors.primaryColor,
                  //               themeContext: context,
                  //             ),
                  //             SizedBox(width: 15.w),
                  //             Expanded(
                  //               child: Text(
                  //                 'Notification preferences',
                  //                 style: TextStyle(
                  //                   fontSize: 15.sp,
                  //                   fontFamily: 'Urbanist',
                  //                   color: isDark
                  //                       ? Colors.white
                  //                       : const Color(0xFF001A51),
                  //                   fontWeight: FontWeight.w600,
                  //                 ),
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //       SizedBox(width: 10.w),
                  //       Obx(
                  //         () => Switch.adaptive(
                  //           value: controller.notificationsEnabled.value,
                  //           onChanged: controller.toggleNotifications,
                  //           activeColor: AppColors.primaryColor,
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  // Divider(
                  //   color: isDark ? Colors.white10 : const Color(0xFFF0F2F5),
                  //   height: 1,
                  // ),
                  // Padding(
                  //   padding: EdgeInsets.symmetric(vertical: 12.h),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       Expanded(
                  //         child: Row(
                  //           children: [
                  //             Utils.gradientCircularIcon(
                  //               icon: Icons.dark_mode_outlined,
                  //               iconColor: AppColors.primaryColor,
                  //               themeContext: context,
                  //             ),
                  //             SizedBox(width: 15.w),
                  //             Expanded(
                  //               child: Text(
                  //                 'Change Theme',
                  //                 style: TextStyle(
                  //                   fontSize: 15.sp,
                  //                   fontFamily: 'Urbanist',
                  //                   color: isDark
                  //                       ? Colors.white
                  //                       : const Color(0xFF001A51),
                  //                   fontWeight: FontWeight.w600,
                  //                 ),
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //       SizedBox(width: 10.w),
                  //       Obx(
                  //         () => Container(
                  //           height: 32.h,
                  //           padding: EdgeInsets.all(2.w),
                  //           decoration: BoxDecoration(
                  //             color: isDark
                  //                 ? const Color(0xFF1F3265)
                  //                 : const Color(0xFFF0F2F5),
                  //             borderRadius: BorderRadius.circular(20.r),
                  //           ),
                  //           child: Row(
                  //             mainAxisSize: MainAxisSize.min,
                  //             children: [
                  //               _buildThemeToggleButton(
                  //                 label: 'Light',
                  //                 isSelected: !controller.isDarkMode.value,
                  //                 onTap: () => controller.toggleTheme(false),
                  //               ),
                  //               _buildThemeToggleButton(
                  //                 label: 'Dark',
                  //                 isSelected: controller.isDarkMode.value,
                  //                 onTap: () => controller.toggleTheme(true),
                  //               ),
                  //             ],
                  //           ),
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  Divider(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : const Color(0xFFF0F2F5),
                    height: 1,
                  ),
                  _buildSettingItem(
                    context: context,
                    icon: Icons.support_agent_outlined,
                    title: 'Contact Support',
                    onTap: SupportLinks.contactSupport,
                  ),
                  Divider(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : const Color(0xFFF0F2F5),
                    height: 1,
                  ),
                  _buildSettingItem(
                    context: context,
                    icon: Icons.shield_outlined,
                    title: 'Privacy Policy',
                    onTap: SupportLinks.openPrivacyPolicy,
                  ),
                  Divider(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : const Color(0xFFF0F2F5),
                    height: 1,
                  ),
                  _buildSettingItem(
                    context: context,
                    icon: Icons.delete_outline_rounded,
                    title: 'Delete Account',
                    onTap: () {
                      Get.dialog(
                        Dialog(
                          backgroundColor: isDark
                              ? const Color(0xFF1F3265)
                              : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(20.w),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Delete Account',
                                  style: TextStyle(
                                    color: isDark
                                        ? Colors.white
                                        : const Color(0xFF001A51),
                                    fontSize: 20.sp,
                                    fontFamily: 'Urbanist',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                Text(
                                  'Are you sure you want to delete your account? This action cannot be undone.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: isDark
                                        ? Colors.white70
                                        : const Color(0xFF717182),
                                    fontSize: 16.sp,
                                    fontFamily: 'Urbanist',
                                  ),
                                ),
                                SizedBox(height: 24.h),
                                Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton(
                                        onPressed: () => Get.back(),
                                        style: OutlinedButton.styleFrom(
                                          side: BorderSide(
                                            color: AppColors.primaryColor,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12.r),
                                          ),
                                          padding: EdgeInsets.symmetric(
                                            vertical: 12.h,
                                          ),
                                        ),
                                        child: Text(
                                          'Cancel',
                                          style: TextStyle(
                                            color: AppColors.primaryColor,
                                            fontSize: 16.sp,
                                            fontFamily: 'Urbanist',
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 16.w),
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: () {
                                          Get.back();
                                          controller.deleteAccount();
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColors.primaryColor,
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12.r),
                                          ),
                                          padding: EdgeInsets.symmetric(
                                            vertical: 12.h,
                                          ),
                                        ),
                                        child: Text(
                                          'Delete',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16.sp,
                                            fontFamily: 'Urbanist',
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  Divider(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : const Color(0xFFF0F2F5),
                    height: 1,
                  ),
                  _buildSettingItem(
                    context: context,
                    icon: Icons.logout_rounded,
                    title: 'Logout',
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => LogoutAlertDialog(
                          onLogout: () {
                            Get.back();
                            controller.logout();
                          },
                          onCancel: () {},
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildThemeToggleButton({
  //   required String label,
  //   required bool isSelected,
  //   required VoidCallback onTap,
  // }) {
  //   return GestureDetector(
  //     onTap: onTap,
  //     child: Container(
  //       padding: EdgeInsets.symmetric(horizontal: 12.w),
  //       alignment: Alignment.center,
  //       decoration: BoxDecoration(
  //         color: isSelected ? AppColors.primaryColor : Colors.transparent,
  //         borderRadius: BorderRadius.circular(16.r),
  //       ),
  //       child: Text(
  //         label,
  //         style: TextStyle(
  //           fontSize: 11.sp,
  //           fontFamily: 'Urbanist',
  //           color: isSelected ? Colors.white : const Color(0xFF717182),
  //           fontWeight: FontWeight.w600,
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildSettingItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 4.w),
          child: Row(
            children: [
              Utils.gradientCircularIcon(
                icon: icon,
                iconColor: AppColors.primaryColor,
                themeContext: context,
              ),
              SizedBox(width: 20.w),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontFamily: 'Urbanist',
                    color: isDark ? Colors.white : const Color(0xFF001A51),
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: isDark ? Colors.white24 : const Color(0xFFD1D1D6),
                size: 14.r,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
