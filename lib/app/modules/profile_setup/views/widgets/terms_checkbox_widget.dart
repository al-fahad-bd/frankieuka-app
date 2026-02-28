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
        // Custom Checkbox
        // Obx(() => GestureDetector(
        //   onTap: () => controller.toggleCheckbox(),
        //   child: Container(
        //     width: 44,
        //     height: 44,
        //     decoration: BoxDecoration(
        //       color: controller.isChecked.value
        //           ? const Color(0xFFD4A574)
        //           : Colors.white,
        //       borderRadius: BorderRadius.circular(8),
        //       border: Border.all(
        //         color: controller.isChecked.value
        //             ? const Color(0xFFD4A574)
        //             : const Color(0xFFE0E0E0),
        //         width: 2,
        //       ),
        //     ),
        //     child: controller.isChecked.value
        //         ? const Icon(
        //       Icons.check,
        //       color: Colors.white,
        //       size: 28,
        //     )
        //         : null,
        //   ),
        // )),
       Obx(()=> Checkbox(
         value: controller.isChecked.value,
         onChanged: (value) => controller.isChecked.value = value!,
         checkColor: AppColors.backgroundColor,
         activeColor: AppColors.primaryColor,
         side: BorderSide(
           color: AppColors.strokeColor,
           width: 1.5.w,
         ),
       ),),

        // SizedBox(width: 8.w),

        // Text with styled Terms and Conditions
        Expanded(
          child: Padding(
            padding:  EdgeInsets.only(top: 7.h),
            child: RichText(
              text: TextSpan(
                style:Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textColorWhite,
                  fontWeight: FontWeight.w500
                ),
                children: [
                  TextSpan(
                    text: 'By continuing Sign up you agree to the following our ',
                  ),
                   TextSpan(
                    text: 'Terms',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(
                    text: ' & ',
                  ),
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