import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/payment/views/widgets/show_country_picker_bottom_sheet.dart';
import 'package:get/get.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/utils/utils.dart';
import '../../controllers/payment_controller.dart';

class PaymentInputFields extends StatelessWidget {
  const PaymentInputFields({super.key, required this.controller});
  final PaymentController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labelStyle = theme.textTheme.bodyLarge?.copyWith(
      fontWeight: FontWeight.w700,
      fontFamily: 'Black Sans',
      color: AppColors.primaryColor,
    );

    InputDecoration decoration(String hint) => InputDecoration(
      hintText: hint,
      hintStyle: theme.textTheme.bodyLarge?.copyWith(
        color: AppColors.inputTextColor,
        fontWeight: FontWeight.w500,
      ),
      border: InputBorder.none,
    );

    Widget label(String text) => Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Text(text, style: labelStyle),
    );

    Widget box({
      required Widget child,
      BorderRadius? radius,
      double height = 45,
    }) =>
        Container(
          height: height.h,
          padding: EdgeInsets.all(10.r),
          decoration: BoxDecoration(
            color: AppColors.surfaceColor,
            borderRadius: radius,
          ),
          child: child,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label('Email'),
        Utils.customTextField(
          context: context,
          hintText: 'Enter email',
          radius: 25.r,
        ),
        16.verticalSpace,

        label('Card Information'),
        box(
          radius: BorderRadius.vertical(top: Radius.circular(22.w)),
          child: Row(
            children: [
              Expanded(child: TextField(decoration: decoration('**** **** **** ****'))),
              ...controller.paymentCards.map(
                    (e) => Padding(
                  padding: EdgeInsets.only(left: 2.w),
                  child: Image.asset(e, width: 25.w, height: 17.h),
                ),
              ),
            ],
          ),
        ),
        1.verticalSpace,

        Row(
          children: [
            Expanded(
              child: box(
                radius: BorderRadius.only(bottomLeft: Radius.circular(22.w)),
                child: TextField(decoration: decoration('MM/YY')),
              ),
            ),
            1.horizontalSpace,
            Expanded(
              child: box(
                radius: BorderRadius.only(bottomRight: Radius.circular(22.w)),
                child: Row(
                  children: [
                    Expanded(child: TextField(decoration: decoration('CVC'))),
                    Image.asset(AppIcons.cvcIcon, width: 26.w, height: 16.h),
                  ],
                ),
              ),
            ),
          ],
        ),

        16.verticalSpace,
        label('Card holder name'),
        Utils.customTextField(
          context: context,
          hintText: 'Enter card holder name',
          radius: 25.r,
        ),

        16.verticalSpace,
        label('Card information'),
        GestureDetector(
          onTap: () => showCountryPicker(
            context: context,
            controller: controller,
          ),
          child: box(
            radius: BorderRadius.vertical(top: Radius.circular(22.w)),
            height: 44,
            child: Obx(
                  () => Row(
                children: [
                  Expanded(
                    child: Text(
                      controller.selectedCountry.value,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: AppColors.inputTextColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Icon(Icons.keyboard_arrow_down_rounded,
                      color: AppColors.primaryColor),
                ],
              ),
            ),
          ),
        ),
        1.verticalSpace,
        box(
          radius: BorderRadius.vertical(bottom: Radius.circular(22.w)),
          height: 44,
          child: TextField(decoration: decoration('ZIP')),
        ),
        24.h.verticalSpace,
        Utils.primaryButton(context: context,title: 'Pay'),
        32.h.verticalSpace
      ],
    );
  }
}


/*
class PaymentInputFields extends StatelessWidget {
  const PaymentInputFields({super.key, required this.controller});

  final PaymentController controller;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.bodyLarge?.copyWith(
      fontWeight: FontWeight.w700,
      fontFamily: 'Black Sans',
      color: AppColors.primaryColor,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Email', style: textTheme),
        SizedBox(height: 8.h),
        Utils.customTextField(
          context: context,
          hintText: 'Enter email',
          radius: 25.r,
        ),
        SizedBox(height: 16..h),
        Text('Card Information', style: textTheme),
        SizedBox(height: 8.h),
        Container(
          height: 45.h,
          padding: EdgeInsets.all(10.r),
          decoration: BoxDecoration(
            color: AppColors.surfaceColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(22.w),
              topRight: Radius.circular(22.w),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: '**** **** **** **** ',
                    hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.inputTextColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              ...List.generate(controller.paymentCards.length, (index) {
                return Padding(
                  padding: EdgeInsets.only(left: 2.w),
                  child: Image.asset(
                    controller.paymentCards[index],
                    width: 25.w,
                    height: 17.h,
                  ),
                );
              }),
            ],
          ),
        ),
        SizedBox(height: 1.h),
        Row(
          spacing: 1.w,
          children: [
            Expanded(
              child: Container(
                height: 45.h,
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: AppColors.surfaceColor,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(22.w),
                  ),
                ),
                child:  TextField(
                  decoration: InputDecoration(
                    hintText: 'MM/YY',
                    hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.inputTextColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                height: 45.h,
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: AppColors.surfaceColor,
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(22.w),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'CVC',
                          hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.inputTextColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    Image.asset(AppIcons.cvcIcon, width: 26.w, height: 16.h),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        Text('Card holder name', style: textTheme),
        SizedBox(height: 8.h),
        Utils.customTextField(
          context: context,
          hintText: 'Enter card holder name',
          radius: 25.r,
        ),
        SizedBox(height: 16.h),
        Text('Card information',style: textTheme,),
        SizedBox(height: 8.h,),
        GestureDetector(
          onTap: (){
            showCountryPicker(context: context,controller: controller);
          },
          child: Container(
            height: 44.h,
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: AppColors.surfaceColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(22.w),
                topRight: Radius.circular(22.w),
              ),
            ),
            child: Obx(()=>Row(
              children: [
                Expanded(
                  child: Text(controller.selectedCountry.value, style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.inputTextColor,
                    fontWeight: FontWeight.w500,
                  ),),
                ),
                Icon(Icons.keyboard_arrow_down_rounded, color:  AppColors.primaryColor,)
              ],
            )),
          ),
        ),
        SizedBox(height: 1.h,),
        Container(
          height: 44.h,
          padding: EdgeInsets.all(10.r),
          decoration: BoxDecoration(
            color: AppColors.surfaceColor,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(22.w),
              bottomRight: Radius.circular(22.w),
            ),
          ),
          child:  TextField(
            decoration: InputDecoration(
              hintText: 'ZIP',
              hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.inputTextColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
 */
