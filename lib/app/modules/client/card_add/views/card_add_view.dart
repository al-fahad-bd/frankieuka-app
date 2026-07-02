import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/app/routes/app_pages.dart';
import 'package:lavishly/core/constants/app_colors.dart';
import 'package:lavishly/core/constants/app_images.dart';
import 'package:lavishly/core/utils/card_input_formatter.dart';
import 'package:lavishly/core/utils/utils.dart';
import 'package:get/get.dart';

import '../controllers/card_add_controller.dart';

class CardAddView extends GetView<CardAddController> {
  const CardAddView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.bodyLarge?.copyWith(
      fontWeight: FontWeight.w700,
      fontFamily: 'Black Sans',
      color: AppColors.primaryColor,
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Utils.backButton(iconColor: AppColors.black),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              10.h.verticalSpace,
              Align(
                alignment: Alignment.center,
                child: Image.asset(
                  AppImages.stripeLogo,
                  width: 96.w,
                  height: 40.h,
                ),
              ),
              20.h.verticalSpace,

              // 2-Step Progress Indicator (Only for professionals)
              Obx(() {
                if (controller.userRole.value == 'PROFESSIONAL') {
                  return Column(
                    children: [
                      _buildStepIndicator(context),
                      24.h.verticalSpace,
                    ],
                  );
                }
                return const SizedBox.shrink();
              }),

              Obx(() {
                final isStep1Done = controller.isStep1Completed.value;
                final isProfessional =
                    controller.userRole.value == 'PROFESSIONAL';

                if (isStep1Done) {
                  if (!isProfessional) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        40.h.verticalSpace,
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(24.r),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(
                              color: Colors.green.withValues(alpha: 0.2),
                            ),
                          ),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.check_circle_outline,
                                color: Colors.green,
                                size: 72,
                              ),
                              16.h.verticalSpace,
                              Text(
                                'Card Added Successfully!',
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                  fontFamily: 'Urbanist',
                                ),
                              ),
                              8.h.verticalSpace,
                              Text(
                                'Returning to previous screen...',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.grey[600],
                                  fontFamily: 'Urbanist',
                                ),
                              ),
                              24.h.verticalSpace,
                              Utils.primaryButton(
                                context: context,
                                title: 'Continue',
                                backgroundColor: AppColors.primaryColor,
                                textColor: Colors.white,
                                onTap: () {
                                  // Navigate to parent screen
                                  Get.offAllNamed(Routes.PARENT_SCREEN);
                                },
                              ),
                            ],
                          ),
                        ),
                        40.h.verticalSpace,
                      ],
                    );
                  }

                  return Column(
                    children: [
                      _buildSuccessBanner(context),
                      40.h.verticalSpace,
                      Obx(
                        () => Utils.primaryButton(
                          context: context,
                          title: controller.isLoading.value
                              ? null
                              : 'Stripe Create Account',
                          backgroundColor: AppColors.primaryColor,
                          textColor: Colors.white,
                          child: controller.isLoading.value
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 20.w,
                                      height: 20.w,
                                      child: const CircularProgressIndicator(
                                        color: AppColors.backgroundColor,
                                        strokeWidth: 2,
                                      ),
                                    ),
                                    SizedBox(width: 12.w),
                                    Text(
                                      'Connecting to Stripe...',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Black Sans',
                                      ),
                                    ),
                                  ],
                                )
                              : null,
                          onTap: controller.isLoading.value
                              ? null
                              : controller.createStripeAccountAndOnboard,
                        ),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Card holder name', textTheme),
                      8.h.verticalSpace,
                      Utils.customTextField(
                        context: context,
                        controller: controller.cardHolderNameController,
                        hintText: 'Enter card holder name',
                        radius: 25.r,
                      ),
                      16.h.verticalSpace,

                      _buildLabel('Card Information', textTheme),
                      8.h.verticalSpace,
                      _buildCardNumberField(context),
                      1.h.verticalSpace,
                      Row(
                        children: [
                          Expanded(child: _buildExpiryField(context)),
                          1.w.horizontalSpace,
                          Expanded(child: _buildCvcField(context)),
                        ],
                      ),
                      32.h.verticalSpace,

                      Obx(
                        () => Utils.primaryButton(
                          context: context,
                          title: controller.isLoading.value ? null : 'Continue',
                          child: controller.isLoading.value
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 20.w,
                                      height: 20.w,
                                      child: const CircularProgressIndicator(
                                        color: AppColors.backgroundColor,
                                        strokeWidth: 2,
                                      ),
                                    ),
                                    SizedBox(width: 12.w),
                                    Text(
                                      'Linking Card...',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Black Sans',
                                      ),
                                    ),
                                  ],
                                )
                              : null,
                          onTap: controller.isLoading.value
                              ? null
                              : controller.handleAddCard,
                        ),
                      ),

                      if (isProfessional) ...[
                        16.h.verticalSpace,
                        // Locked step 2 button (Only for professionals)
                        Opacity(
                          opacity: 0.5,
                          child: AbsorbPointer(
                            absorbing: true,
                            child: Utils.primaryButton(
                              context: context,
                              title: 'Stripe Create Account (Locked)',
                              backgroundColor: Colors.grey[200],
                              textColor: Colors.grey[600],
                              borderColor: Colors.grey[300],
                              child: null,
                              onTap: null,
                            ),
                          ),
                        ),
                      ],
                    ],
                  );
                }
              }),
              32.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepIndicator(BuildContext context) {
    return Obx(() {
      final step1Done = controller.isStep1Completed.value;
      return Container(
        padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F8FA),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: const Color(0xFFE8EBF0), width: 1.5),
        ),
        child: Row(
          children: [
            // Step 1
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 28.w,
                    height: 28.w,
                    decoration: BoxDecoration(
                      color: step1Done ? Colors.green : AppColors.primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: step1Done
                          ? Icon(Icons.check, color: Colors.white, size: 16.sp)
                          : Text(
                              '1',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13.sp,
                              ),
                            ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'STEP 1',
                          style: TextStyle(
                            fontSize: 9.sp,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Add Card',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            color: step1Done
                                ? Colors.green
                                : AppColors.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Connector line
            Container(
              width: 24.w,
              height: 2.h,
              color: step1Done ? Colors.green : Colors.grey[300],
            ),
            SizedBox(width: 12.w),
            // Step 2
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 28.w,
                    height: 28.w,
                    decoration: BoxDecoration(
                      color: step1Done
                          ? AppColors.primaryColor
                          : Colors.grey[300],
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '2',
                        style: TextStyle(
                          color: step1Done ? Colors.white : Colors.grey[600],
                          fontWeight: FontWeight.bold,
                          fontSize: 13.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'STEP 2',
                          style: TextStyle(
                            fontSize: 9.sp,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Stripe Connect',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            color: step1Done
                                ? AppColors.primaryColor
                                : Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildSuccessBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.green[300]!, width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: Colors.green[700], size: 36.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Payment Card Linked!',
                  style: TextStyle(
                    color: Colors.green[900],
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                    fontFamily: 'Black Sans',
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  'Step 1 has been completed successfully. Please proceed to Step 2 to establish your secure Stripe Merchant Account.',
                  style: TextStyle(
                    color: Colors.green[800],
                    fontSize: 13.sp,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text, TextStyle? style) {
    return Text(text, style: style);
  }

  Widget _buildCardNumberField(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: 45.h,
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 224, 227, 234),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(22.w),
          topRight: Radius.circular(22.w),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller.cardNumberController,
              keyboardType: TextInputType.number,
              style: theme.textTheme.bodyLarge?.copyWith(color: Colors.black),
              inputFormatters: [CardInputFormatters.cardNumber],
              decoration: InputDecoration(
                hintText: '**** **** **** ****',
                hintStyle: theme.textTheme.bodyLarge?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          Image.asset(AppImages.visa, width: 25.w, height: 17.h),
          2.w.horizontalSpace,
          Image.asset(AppImages.masterCard, width: 25.w, height: 17.h),
        ],
      ),
    );
  }

  Widget _buildExpiryField(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: 45.h,
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 224, 227, 234),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(22.w)),
      ),
      child: TextField(
        controller: controller.expiryController,
        keyboardType: TextInputType.datetime,
        style: theme.textTheme.bodyLarge?.copyWith(color: Colors.black),
        inputFormatters: [CardInputFormatters.cardExpiry],
        decoration: InputDecoration(
          hintText: 'MM/YY',
          hintStyle: theme.textTheme.bodyLarge?.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }

  Widget _buildCvcField(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: 45.h,
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 224, 227, 234),
        borderRadius: BorderRadius.only(bottomRight: Radius.circular(22.w)),
      ),
      child: TextField(
        controller: controller.cvcController,
        keyboardType: TextInputType.number,
        obscureText: true,
        style: theme.textTheme.bodyLarge?.copyWith(color: Colors.black),
        inputFormatters: [CardInputFormatters.cardCvc],
        decoration: InputDecoration(
          hintText: 'CVC',
          hintStyle: theme.textTheme.bodyLarge?.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
