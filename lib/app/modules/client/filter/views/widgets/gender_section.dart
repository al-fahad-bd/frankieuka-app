import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../controllers/filter_controller.dart';

class GenderSection extends StatelessWidget {
  const GenderSection({
    super.key,
    required this.controller,
  });

  final FilterController controller;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Gender',
          style: textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w700,
            fontFamily: 'Urbanist',
            color: isDark ? AppColors.white : Colors.black,
          ),
        ),
        SizedBox(height: 10.h),
        Obx(() => Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 50.w,
              runSpacing: 20.h,
              children: List.generate(controller.genders.length, (index) {
                final indexItem = controller.genders[index];
                final isSelected = controller.selectedGender.value == indexItem;

                return GestureDetector(
                  onTap: () {
                    controller.changeGender(indexItem);
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isSelected
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: isSelected
                            ? AppColors.primaryColor
                            : (isDark ? Colors.white54 : Colors.grey[400]),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        indexItem,
                        style: textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Urbanist',
                          color: isDark ? AppColors.white : Colors.grey[700],
                        ),
                      )
                    ],
                  ),
                );
              }),
            )),
      ],
    );
  }
}