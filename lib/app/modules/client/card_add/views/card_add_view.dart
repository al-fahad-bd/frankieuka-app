import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/constants/app_images.dart';
import 'package:frankieuka/core/utils/card_input_formatter.dart';
import 'package:frankieuka/core/utils/utils.dart';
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
              20.h.verticalSpace,
              Align(
                alignment: Alignment.center,
                child: Image.asset(
                  AppImages.stripeLogo,
                  width: 96.w,
                  height: 40.h,
                ),
              ),
              34.h.verticalSpace,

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
                      ? const CircularProgressIndicator(
                          color: AppColors.backgroundColor,
                        )
                      : null,
                  onTap: controller.isLoading.value
                      ? null
                      : controller.handleAddCard,
                ),
              ),
              32.h.verticalSpace,
            ],
          ),
        ),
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
