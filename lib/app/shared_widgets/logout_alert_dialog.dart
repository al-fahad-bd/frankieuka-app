import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_colors.dart';

import '../../core/utils/utils.dart';

class LogoutAlertDialog extends StatelessWidget {
  final VoidCallback onLogout;
  final VoidCallback onCancel;
  final String title;
  final String logoutButtonLabel;
  final String cancelButtonLabel;
  final double? width;

  const LogoutAlertDialog({
    super.key,
    required this.onLogout,
    required this.onCancel,
    this.title = 'You sure want to logout?',
    this.logoutButtonLabel = 'Log out',
    this.cancelButtonLabel = 'Cancel',
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      backgroundColor: isDark ? const Color(0xFF1E3A5F) : Colors.white,
      child: SizedBox(
        width: width ?? 0.85.sw,
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title
              Text(
                title,
                style: TextStyle(
                  color: isDark ? Colors.white : const Color(0xFF001A51),
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Urbanist',
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 32.h),

              // Buttons
              Row(
                children: [
                  // Cancel Button
                  Expanded(
                    child: Utils.primaryButton(
                      context: context,
                      title: cancelButtonLabel,
                      backgroundColor: isDark ? Colors.white10 : const Color(0xFFF0F2F5),
                      textColor: isDark ? Colors.white70 : const Color(0xFF717182),
                      radius: 12.r,
                      onTap: () {
                        onCancel();
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  SizedBox(width: 12.w),

                  // Logout Button
                  Expanded(
                    child: Utils.primaryButton(
                      context: context,
                      title: logoutButtonLabel,
                      backgroundColor: const Color(0xFFFE5975),
                      textColor: Colors.white,
                      radius: 12.r,
                      onTap: () {
                        onLogout();
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}