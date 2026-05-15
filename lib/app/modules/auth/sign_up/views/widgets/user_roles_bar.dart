import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/auth/sign_up/controllers/sign_up_controller.dart';
import 'package:get/get.dart';

import '../../../../../../core/constants/app_icons.dart';

class UserRolesBar extends StatelessWidget {
  const UserRolesBar({super.key, required this.controller});

  final SignUpController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: userRole(
            context: context,
            title: 'Client',
            roleValue: 'Client',
            iconPath: AppIcons.client,
            onTap: () {
              controller.toggleUserRole('Client');
            },
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: userRole(
            context: context,
            title: 'Stylist',
            roleValue: 'Professional',
            iconPath: AppIcons.professional,
            onTap: () {
              controller.toggleUserRole('Professional');
            },
          ),
        ),
      ],
    );
  }

  Widget userRole({
    required BuildContext context,
    required String iconPath,
    required String title,
    required String roleValue,
    VoidCallback? onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Obx(() {
        final isSelected = controller.selectedUserRole.value == roleValue;
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0E1836) : const Color(0xFFE2E2E3),
            borderRadius: BorderRadius.circular(25.r),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFFCCA76A)
                  : (isDark ? const Color(0xFF1F3265) : Colors.transparent),
              width: 1.5.w,
            ),
          ),
          child: Row(
            children: [
              Image.asset(
                iconPath,
                width: 20.w,
                height: 20.h,
                color: isDark
                    ? const Color(0xFF8E98FF)
                    : const Color(0xFF001A51),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Urbanist',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : const Color(0xFF001A51),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: 4.w),
              Container(
                width: 20.r,
                height: 20.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFFCCA76A)
                        : (isDark
                              ? const Color(0xFF1F3265)
                              : const Color(0xFFC4C4C7)),
                    width: 1.5,
                  ),
                ),
                child: isSelected
                    ? Center(
                        child: Container(
                          width: 10.r,
                          height: 10.r,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFCCA76A),
                          ),
                        ),
                      )
                    : null,
              ),
            ],
          ),
        );
      }),
    );
  }
}
