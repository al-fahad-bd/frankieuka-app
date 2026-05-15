import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/utils/utils.dart';
import 'package:get/get.dart';

import '../controllers/stripe_controller.dart';

class StripeView extends GetView<StripeController> {
  const StripeView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundColor : Colors.white,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.backgroundColor : Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Utils.backButton(
          iconColor: isDark ? Colors.white : Colors.black,
        ),
        title: Text(
          'Stripe Account',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppColors.primaryColor,
            fontFamily: 'Black Sans',
            fontSize: 24.sp,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SizedBox(height: 30.h),
            // Header Section
            Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.surfaceColor
                    : const Color(0xFFF0F2F5),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: isDark ? Colors.transparent : const Color(0xFFDCE2E9),
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.account_balance_wallet_outlined,
                    size: 60.sp,
                    color: AppColors.primaryColor,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Manage Your Stripe Payouts',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: isDark ? Colors.white : const Color(0xFF001A51),
                      fontWeight: FontWeight.w700,
                      fontSize: 20.sp,
                      fontFamily: 'Urbanist',
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Connect your Stripe account to receive payments and track your withdrawal history.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isDark
                          ? AppColors.appGrey
                          : const Color(0xFF717182),
                      fontSize: 14.sp,
                      fontFamily: 'Urbanist',
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40.h),
            // Actions Section
            Obx(
              () => Utils.primaryButton(
                context: context,
                title: controller.isLoading.value
                    ? 'Processing...'
                    : 'Stripe Connect',
                child: controller.isLoading.value
                    ? SizedBox(
                        height: 20.h,
                        width: 20.w,
                        child: const CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : null,
                onTap: controller.isLoading.value
                    ? null
                    : () {
                        controller.createStripeAccount();
                      },
              ),
            ),
            SizedBox(height: 16.h),
            // Obx(
            //   () => Utils.primaryButton(
            //     context: context,
            //     title: controller.isHistoryLoading.value ? 'Fetching Link...' : 'Withdraw History',
            //     backgroundColor: isDark ? AppColors.surfaceColor : Colors.white,
            //     textColor: isDark ? Colors.white : AppColors.primaryColor,
            //     borderColor: AppColors.primaryColor,
            //     borderWidth: 1.5,
            //     child: controller.isHistoryLoading.value
            //         ? SizedBox(
            //             height: 20.h,
            //             width: 20.w,
            //             child: CircularProgressIndicator(
            //               color: isDark ? Colors.white : AppColors.primaryColor,
            //               strokeWidth: 2,
            //             ),
            //           )
            //         : null,
            //     onTap: controller.isHistoryLoading.value
            //         ? null
            //         : () {
            //             controller.getWithdrawHistoryLink();
            //           },
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
