import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/routes/app_pages.dart';
import 'package:frankieuka/app/shared_widgets/custom_alert_dialog.dart';
import 'package:frankieuka/app/shared_widgets/logout_alert_dialog.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/utils/utils.dart';
import '../controllers/profile_controller.dart';
import 'package:get/get.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: isDark ? AppColors.surfaceColor : Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header Section
            Container(
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceColor : Colors.white,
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
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 20.h,
                  ),
                  child: Obx(() {
                    final client =
                        controller.homeController.clientData.value?.data;
                    return Row(
                      children: [
                        SizedBox(
                          width: 90.w,
                          height: 90.w,
                          child: Center(
                            child: Container(
                              padding: EdgeInsets.all(4.r),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.primaryColor,
                                  width: 2,
                                ),
                              ),
                              child: ClipOval(
                                child:
                                    (client?.profileImage == null ||
                                        client!.profileImage!.isEmpty)
                                    ? Image.asset(
                                        'assets/images/profile.png',
                                        fit: BoxFit.cover,
                                      )
                                    : Image.network(
                                        client.profileImage!,
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                        height: double.infinity,
                                        errorBuilder: (_, __, ___) =>
                                            const Icon(Icons.person),
                                      ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        // Name & Email Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                client?.name ?? 'Cameron Williamson',
                                style: textTheme.headlineSmall?.copyWith(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Urbanist',
                                  color: isDark
                                      ? Colors.white
                                      : const Color(0xFF001A51),
                                ),
                              ),
                              SizedBox(height: 4.h),
                              // Email
                              Text(
                                client?.email ?? 'michael.mitc@example.com',
                                style: textTheme.bodyMedium?.copyWith(
                                  fontSize: 13.sp,
                                  fontFamily: 'Urbanist',
                                  fontWeight: FontWeight.w500,
                                  color: isDark
                                      ? Colors.white70
                                      : const Color(0xFF717182),
                                ),
                              ),
                              SizedBox(height: 16.h),
                              // Edit Profile Button
                              Utils.primaryButton(
                                context: context,
                                onTap: () {
                                  Get.toNamed(Routes.EDIT_PROFILE);
                                },
                                width: 150.w,
                                height: 38.h,
                                radius: 20.r,
                                backgroundColor: AppColors.primaryColor,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.edit_outlined,
                                      size: 16.r,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      'Edit Profile',
                                      style: TextStyle(
                                        fontSize: 14.sp,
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
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  // _buildSettingItem(
                  //   context: context,
                  //   icon: Icons.location_on_outlined,
                  //   title: 'Location & Address',
                  //   onTap: () {
                  //     // Add location & address action
                  //     showDialog(
                  //       context: context,
                  //       builder: (context) => ReusableAlertDialog(
                  //         title: 'Change Location',
                  //         textFields: [
                  //           TextFieldConfig(
                  //             hintText: 'Enter your location',
                  //             initialValue:
                  //                 '6391 Elgin St.  Celina, Delaware 10299',
                  //           ),
                  //         ],
                  //         onSave: (values) {
                  //           print('New location: ${values[0]}');
                  //         },
                  //         onCancel: () {},
                  //       ),
                  //     );
                  //   },
                  // ),
                  // Divider(
                  //   color: isDark ? Colors.white10 : const Color(0xFFF0F2F5),
                  //   height: 1,
                  // ),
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
                    color: isDark ? Colors.white10 : const Color(0xFFF0F2F5),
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
                    color: isDark ? Colors.white10 : const Color(0xFFF0F2F5),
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
    return GestureDetector(
      onTap: onTap,
      //borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Utils.gradientCircularIcon(
                    icon: icon,
                    iconColor: AppColors.primaryColor,
                    themeContext: context,
                  ),
                  SizedBox(width: 15.w),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontFamily: 'Urbanist',
                        color: isDark ? Colors.white : const Color(0xFF001A51),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 10.w),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: isDark ? Colors.white38 : const Color(0xFF717182),
              size: 16.r,
            ),
          ],
        ),
      ),
    );
  }
}
