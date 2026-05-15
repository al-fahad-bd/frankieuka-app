import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/profile_setup/controllers/profile_setup_controller.dart';
import 'package:get/get.dart';

import '../../../../../core/constants/app_colors.dart';

class TermsCheckboxWidget extends StatelessWidget {
  final ProfileSetupController controller;
  const TermsCheckboxWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(
          () => Checkbox(
            value: controller.isChecked.value,
            onChanged: (value) => controller.isChecked.value = value!,
            checkColor: AppColors.backgroundColor,
            activeColor: AppColors.primaryColor,
            side: BorderSide(color: AppColors.strokeColor, width: 1.5.w),
          ),
        ),

        // Text with styled Terms and Conditions
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: 7.h),
            child: RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textColorWhite,
                  fontWeight: FontWeight.w500,
                ),
                children: [
                  TextSpan(
                    text:
                        'By continuing Sign up you agree to the following our ',
                    // style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    //   color: Colors.black,
                    //   fontWeight: FontWeight.w500,
                    // ),
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextSpan(
                    text: 'Terms',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(text: ' & '),
                  TextSpan(
                    text: 'Conditions.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
