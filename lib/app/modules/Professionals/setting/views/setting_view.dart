import 'package:flutter/material.dart';
import 'package:lavishly/app/modules/Professionals/homeScreen/views/widgets/appbare.dart';
import 'package:lavishly/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:lavishly/core/utils/support_links.dart';
import '../controllers/setting_controller.dart';

class SettingView extends GetView<SettingController> {
  const SettingView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF000C2B)
          : const Color(0xFFFBFBFB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const HomeHeaderWidget(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Account Section
                    _buildSectionHeader(isDark, 'Account'),
                    const SizedBox(height: 12),
                    _buildSettingTile(
                      isDark,
                      icon: Icons.person_outline,
                      title: 'My Profile',
                      onTap: () {
                        Get.toNamed(Routes.PROFILE_PRO);
                      },
                    ),
                    const SizedBox(height: 12),
                    // _buildSettingTile(
                    //   isDark,
                    //   icon: Icons.credit_card,
                    //   title: 'Stripe Account',
                    //   onTap: () {
                    //     Get.toNamed(Routes.STRIPE_ACCOUNT);
                    //   },
                    // ),
                    // const SizedBox(height: 12),
                    _buildSettingTile(
                      isDark,
                      icon: Icons.credit_card_outlined,
                      title: 'Payment Methods',
                      onTap: () {
                        Get.toNamed(Routes.CARD_ADD);
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildSettingTile(
                      isDark,
                      icon: Icons.star_border,
                      title: 'My Reviews',
                      onTap: () {
                        Get.toNamed(Routes.MY_REVIEWS);
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildSettingTile(
                      isDark,
                      icon: Icons.person_outline,
                      title: 'Update Profile',
                      onTap: () {
                        Get.toNamed(Routes.UPDATE_PROFILE);
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildSettingTile(
                      isDark,
                      icon: Icons.key_outlined,
                      title: 'Change password',
                      onTap: () {
                        Get.toNamed(Routes.CHANGE_PASSWORD);
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildSettingTile(
                      isDark,
                      icon: Icons.delete_outline_rounded,
                      title: 'Delete Account',
                      onTap: () {
                        Get.dialog(
                          Dialog(
                            backgroundColor: isDark
                                ? const Color(0xFF1F3265)
                                : Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Delete Account',
                                    style: TextStyle(
                                      color: isDark
                                          ? Colors.white
                                          : const Color(0xFF001A51),
                                      fontSize: 20,
                                      fontFamily: 'Urbanist',
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Are you sure you want to delete your account? This action cannot be undone.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: isDark
                                          ? Colors.white70
                                          : const Color(0xFF717182),
                                      fontSize: 16,
                                      fontFamily: 'Urbanist',
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: OutlinedButton(
                                          onPressed: () => Get.back(),
                                          style: OutlinedButton.styleFrom(
                                            side: const BorderSide(
                                              color: Color(0xFFFD6C57),
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 12,
                                            ),
                                          ),
                                          child: const Text(
                                            'Cancel',
                                            style: TextStyle(
                                              color: Color(0xFFFD6C57),
                                              fontSize: 16,
                                              fontFamily: 'Urbanist',
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: ElevatedButton(
                                          onPressed: () {
                                            Get.back();
                                            controller.deleteAccount();
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(
                                              0xFFFD6C57,
                                            ),
                                            elevation: 0,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 12,
                                            ),
                                          ),
                                          child: const Text(
                                            'Delete',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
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
                    const SizedBox(height: 24),

                    // Notification Section
                    // _buildSectionHeader(isDark, 'Notification'),
                    // const SizedBox(height: 12),
                    // Container(
                    //   padding: const EdgeInsets.symmetric(vertical: 8),
                    //   decoration: BoxDecoration(
                    //     color: isDark ? const Color(0xFF1F3265) : Colors.white,
                    //     borderRadius: BorderRadius.circular(12),
                    //     border: isDark
                    //         ? null
                    //         : Border.all(color: const Color(0xFFE2E2E3)),
                    //   ),
                    //   child: Column(
                    //     children: [
                    //       _buildSwitchTile(
                    //         isDark,
                    //         icon: Icons.notifications_none_rounded,
                    //         title: 'Push Notifications',
                    //         value: controller.isPushNetification,
                    //       ),
                    //       _buildSwitchTile(
                    //         isDark,
                    //         icon: Icons.notifications_none_rounded,
                    //         title: 'Booking Alerts',
                    //         value: controller.isBookingAlert,
                    //       ),
                    //       _buildSwitchTile(
                    //         isDark,
                    //         icon: Icons.notifications_none_rounded,
                    //         title: 'Payment Alerts',
                    //         value: controller.isPaymentAlert,
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    const SizedBox(height: 24),

                    // Support Section
                    _buildSectionHeader(isDark, 'Support'),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1F3265) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: isDark
                            ? null
                            : Border.all(color: const Color(0xFFE2E2E3)),
                      ),
                      child: Column(
                        children: [
                          _buildSettingRow(
                            isDark,
                            icon: Icons.contact_support_outlined,
                            title: 'Contact Support',
                            onTap: SupportLinks.contactSupport,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 50),
                            child: Divider(
                              height: 1,
                              color: isDark
                                  ? const Color(0xFF000C2B)
                                  : const Color(0xFFE2E2E3),
                            ),
                          ),
                          _buildSettingRow(
                            isDark,
                            icon: Icons.shield_outlined,
                            title: 'Privacy Policy',
                            onTap: SupportLinks.openPrivacyPolicy,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Text(
                    //       'App Theme',
                    //       style: TextStyle(
                    //         color: isDark
                    //             ? Colors.white
                    //             : const Color(0xFF001A51),
                    //         fontSize: 16,
                    //         fontFamily: 'Urbanist',
                    //         fontWeight: FontWeight.w600,
                    //         letterSpacing: -0.50,
                    //       ),
                    //     ),
                    //     Obx(
                    //       () => Container(
                    //         padding: const EdgeInsets.all(4),
                    //         decoration: BoxDecoration(
                    //           color: isDark
                    //               ? const Color(0xFF1F3265)
                    //               : const Color(0xFFF0F2F5),
                    //           borderRadius: BorderRadius.circular(30),
                    //           border: isDark
                    //               ? null
                    //               : Border.all(color: const Color(0xFFE2E2E3)),
                    //         ),
                    //         child: Row(
                    //           children: [
                    //             _buildThemeOption(
                    //               'Light',
                    //               !controller.isDarkMode.value,
                    //               () => controller.toggleTheme(false),
                    //               context,
                    //             ),
                    //             _buildThemeOption(
                    //               'Dark',
                    //               controller.isDarkMode.value,
                    //               () => controller.toggleTheme(true),
                    //               context,
                    //             ),
                    //           ],
                    //         ),
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    const SizedBox(height: 20),

                    // Logout Button
                    GestureDetector(
                      onTap: () {
                        Get.dialog(
                          Dialog(
                            backgroundColor: isDark
                                ? const Color(0xFF1F3265)
                                : Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Logout',
                                    style: TextStyle(
                                      color: isDark
                                          ? Colors.white
                                          : const Color(0xFF001A51),
                                      fontSize: 20,
                                      fontFamily: 'Urbanist',
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Are you sure you want to logout?',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: isDark
                                          ? Colors.white70
                                          : const Color(0xFF717182),
                                      fontSize: 16,
                                      fontFamily: 'Urbanist',
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: OutlinedButton(
                                          onPressed: () => Get.back(),
                                          style: OutlinedButton.styleFrom(
                                            side: const BorderSide(
                                              color: Color(0xFFFD6C57),
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 12,
                                            ),
                                          ),
                                          child: const Text(
                                            'Cancel',
                                            style: TextStyle(
                                              color: Color(0xFFFD6C57),
                                              fontSize: 16,
                                              fontFamily: 'Urbanist',
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: ElevatedButton(
                                          onPressed: () {
                                            Get.back();
                                            controller.logout();
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(
                                              0xFFFD6C57,
                                            ),
                                            elevation: 0,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 12,
                                            ),
                                          ),
                                          child: const Text(
                                            'Logout',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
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
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF000C2B)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFFFD6C57),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.logout_rounded,
                              color: Color(0xFFFD6C57),
                              size: 24,
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              'Logout',
                              style: TextStyle(
                                color: Color(0xFFFD6C57),
                                fontSize: 16,
                                fontFamily: 'Urbanist',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            const Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: Color(0xFFFD6C57),
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildThemeOption(
  //   String label,
  //   bool isSelected,
  //   VoidCallback onTap,
  //   BuildContext context,
  // ) {
  //   final isDark = Theme.of(context).brightness == Brightness.dark;
  //   return GestureDetector(
  //     onTap: onTap,
  //     child: Container(
  //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  //       decoration: BoxDecoration(
  //         color: isSelected ? const Color(0xFFCCA76A) : Colors.transparent,
  //         borderRadius: BorderRadius.circular(20),
  //       ),
  //       child: Text(
  //         label,
  //         style: TextStyle(
  //           color: isSelected
  //               ? Colors.white
  //               : (isDark ? const Color(0xFF8E98FF) : const Color(0xFF717182)),
  //           fontSize: 14,
  //           fontFamily: 'Urbanist',
  //           fontWeight: FontWeight.w700,
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildSectionHeader(bool isDark, String title) {
    return Text(
      title,
      style: TextStyle(
        color: isDark ? Colors.white : const Color(0xFF001A51),
        fontSize: 14,
        fontFamily: 'Urbanist',
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildSettingTile(
    bool isDark, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1F3265) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: isDark ? null : Border.all(color: const Color(0xFFE2E2E3)),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isDark ? Colors.white : const Color(0xFF717182),
              size: 24,
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                color: isDark ? Colors.white : const Color(0xFF001A51),
                fontSize: 16,
                fontFamily: 'Urbanist',
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: isDark ? Colors.white : const Color(0xFF717182),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingRow(
    bool isDark, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        onTap: onTap,
        leading: Icon(
          icon,
          color: isDark ? Colors.white : const Color(0xFF717182),
          size: 24,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isDark ? Colors.white : const Color(0xFF001A51),
            fontSize: 16,
            fontFamily: 'Urbanist',
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios_rounded,
          color: isDark ? Colors.white : const Color(0xFF717182),
          size: 16,
        ),
      ),
    );
  }

  // Widget _buildSwitchTile(
  //   bool isDark, {
  //   required IconData icon,
  //   required String title,
  //   required RxBool value,
  // }) {
  //   return Obx(
  //     () => Material(
  //       color: Colors.transparent,
  //       child: ListTile(
  //         leading: Icon(
  //           icon,
  //           color: isDark ? Colors.white : const Color(0xFF717182),
  //           size: 24,
  //         ),
  //         title: Text(
  //           title,
  //           style: TextStyle(
  //             color: isDark ? Colors.white : const Color(0xFF001A51),
  //             fontSize: 16,
  //             fontFamily: 'Urbanist',
  //             fontWeight: FontWeight.w500,
  //           ),
  //         ),
  //         trailing: Transform.scale(
  //           scale: 0.8,
  //           child: CupertinoSwitch(
  //             value: value.value,
  //             activeTrackColor: const Color(0xFF00C950),
  //             onChanged: (bool newValue) {
  //               value.value = newValue;
  //             },
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }
}
