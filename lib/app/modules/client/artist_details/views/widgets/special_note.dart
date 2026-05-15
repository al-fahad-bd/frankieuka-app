import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/utils/utils.dart';
import 'package:frankieuka/app/modules/client/artist_details/controllers/artist_details_controller.dart';
import 'package:get/get.dart';

class SpecialNote extends StatelessWidget {
  const SpecialNote({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final controller = Get.find<ArtistDetailsController>();
    final textTheme = Theme.of(context).textTheme.bodyLarge?.copyWith(
      fontFamily: 'Urbanist',
      fontWeight: FontWeight.w700,
      color: AppColors.primaryColor,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: textTheme,
            children: <TextSpan>[
              const TextSpan(text: 'Special note '),
              TextSpan(
                text: '(Optional)',
                style: textTheme?.copyWith(
                  color: isDark ? Colors.white70 : const Color(0xFF717182),
                  fontWeight: FontWeight.w400,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8.h),
        Utils.customTextField(
          context: context,
          controller: controller.notesController,
          hintText: 'Write here',
          borderColor: isDark
              ? AppColors.inputTextColor.withOpacity(0.3)
              : const Color(0xFFDCE2E9),
          radius: 12.r,
          maxLine: 4,
          textColor: isDark ? Colors.white : const Color(0xFF001A51),
          filledColor: isDark ? AppColors.surfaceColor : Colors.white,
        ),
      ],
    );
  }
}
