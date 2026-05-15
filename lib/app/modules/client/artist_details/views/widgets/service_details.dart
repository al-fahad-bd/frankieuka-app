import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/utils/utils.dart';
import '../../controllers/artist_details_controller.dart';

class ServiceDetails extends StatelessWidget {
  const ServiceDetails({super.key, required this.controller});

  final ArtistDetailsController controller;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Obx(() {
        // Loading state
        if (controller.isLoading.value) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(40.h),
              child: CircularProgressIndicator(color: AppColors.primaryColor),
            ),
          );
        }

        // Error state
        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Column(
              children: [
                SizedBox(height: 40.h),
                Text(
                  controller.errorMessage.value,
                  style: textTheme.bodyLarge?.copyWith(
                    color: isDark
                        ? AppColors.inputTextColor
                        : const Color(0xFF717182),
                    fontFamily: 'Urbanist',
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16.h),
                ElevatedButton(
                  onPressed: controller.refreshProfessionalDetails,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final services = controller.services;

        // Empty state
        if (services.isEmpty) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(40.h),
              child: Text(
                'No services available',
                style: textTheme.bodyLarge?.copyWith(
                  color: isDark
                      ? AppColors.inputTextColor
                      : const Color(0xFF717182),
                  fontFamily: 'Urbanist',
                ),
              ),
            ),
          );
        }

        return Column(
          children: [
            Column(
              spacing: 16.h,
              children: List.generate(services.length, (index) {
                final service = services[index];
                final title = service.title ?? 'Unnamed Service';
                final currency = (service.currency?.isNotEmpty == true) ? service.currency! : 'USD';
                final price = service.price != null ? '${service.price}' : '0';
                final duration = service.durationInMinutes != null
                    ? '${service.durationInMinutes} min'
                    : 'N/A';
                final category = service.category ?? '';

                return Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 16.h,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.r),
                    color: isDark ? AppColors.surfaceColor : Colors.white,
                    boxShadow: isDark
                        ? null
                        : [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10.h,
                    children: [
                      // Title + Price row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  style: textTheme.titleMedium?.copyWith(
                                    color: isDark
                                        ? AppColors.white
                                        : const Color(0xFF001A51),
                                    fontFamily: 'Urbanist',
                                    fontWeight: FontWeight.w700,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                if (category.isNotEmpty)
                                  Text(
                                    category,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: AppColors.primaryColor,
                                      fontFamily: 'Urbanist',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            "$price $currency".trim(),
                            style: textTheme.titleMedium?.copyWith(
                              color: AppColors.primaryColor,
                              fontFamily: 'Urbanist',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),

                      // Duration + Select row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Wrap(
                            spacing: 6.w,
                            children: [
                              Icon(
                                Icons.access_time,
                                color: isDark
                                    ? AppColors.inputTextColor
                                    : const Color(0xFF717182),
                                size: 16.r,
                              ),
                              Text(
                                duration,
                                style: textTheme.bodyLarge?.copyWith(
                                  color: isDark
                                      ? AppColors.inputTextColor
                                      : const Color(0xFF717182),
                                  fontFamily: 'Urbanist',
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            alignment: Alignment.center,
                            padding: EdgeInsets.only(left: 12.r),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: isDark
                                    ? AppColors.subTitleColor.withValues(
                                        alpha: 0.3,
                                      )
                                    : const Color(0xFFDCE2E9),
                              ),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Row(
                              spacing: 4.w,
                              children: [
                                Text(
                                  'Select',
                                  style: textTheme.bodyLarge?.copyWith(
                                    color: isDark
                                        ? AppColors.subTitleColor
                                        : const Color(0xFF717182),
                                    fontFamily: 'Urbanist',
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Obx(
                                  () => Checkbox(
                                    splashRadius: 0,
                                    visualDensity: VisualDensity.compact,
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    value: controller.selectedServiceIds
                                        .contains(service.id),
                                    onChanged: (value) =>
                                        controller.toggleService(service.id),
                                    checkColor: Colors.white,
                                    activeColor: AppColors.primaryColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4.r),
                                    ),
                                    side: BorderSide(
                                      color: isDark
                                          ? AppColors.subTitleColor
                                          : const Color(0xFFDCE2E9),
                                      width: 1.w,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
            ),
            SizedBox(height: 24.h),
            Utils.primaryButton(
              context: context,
              title: 'Continue',
              backgroundColor: controller.selectedServiceIds.isNotEmpty
                  ? AppColors.primaryColor
                  : Colors.grey,
              onTap: controller.selectedServiceIds.isEmpty
                  ? null
                  : () => controller.updateSelectedTabIndex(5),
            ),
            SizedBox(height: 40.h),
          ],
        );
      }),
    );
  }
}
