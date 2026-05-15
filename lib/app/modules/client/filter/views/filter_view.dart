import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/filter/views/widgets/gender_section.dart';
import 'package:frankieuka/app/modules/client/filter/views/widgets/value_slider.dart';
import 'package:frankieuka/core/constants/app_colors.dart';

import 'package:get/get.dart';

import '../controllers/filter_controller.dart';

class FilterView extends GetView<FilterController> {
  const FilterView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60.h,
        backgroundColor: isDark ? Colors.transparent : Colors.white,
        elevation: 0,
        leadingWidth: 100.w,
        leading: Center(
          child: TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: isDark ? AppColors.white : const Color(0xFF001A51),
              ),
            ),
          ),
        ),
        title: Text(
          '', // Title hidden as per image
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 10.w),
            child: TextButton(
              onPressed: () {
                controller.resetFilters();
              },
              child: Text(
                'Reset',
                style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColors.white : const Color(0xFF001A51),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            // Rating Selection
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Services',
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: isDark ? AppColors.white : Colors.black,
                  ),
                ),
                Obx(
                  () => Text(
                    '${controller.serviceRating.value.toStringAsFixed(1)} Star',
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: isDark ? AppColors.white : Colors.grey[600],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Obx(
              () => RatingBar.builder(
                initialRating: controller.serviceRating.value,
                minRating: 1,
                direction: Axis.horizontal,
                itemCount: 5,
                itemPadding: EdgeInsets.only(right: 8.w),
                itemSize: 28.r,
                unratedColor: Colors.grey[300],
                itemBuilder: (context, _) =>
                    Icon(Icons.star_rounded, color: Colors.amber[600]),
                onRatingUpdate: (rating) {
                  controller.updateServiceRating(rating);
                },
              ),
            ),
            SizedBox(height: 32.h),
            GenderSection(controller: controller),
            SizedBox(height: 32.h),
            Obx(
              () => ValueSlider(
                currentValue: controller.distance.value,
                title: 'Services', // Image says Services for Distance too
                titleValue:
                    '${controller.distance.value.toStringAsFixed(1)} km',
                onChanged: (value) {
                  controller.updateDistance(value);
                },
              ),
            ),
            SizedBox(height: 32.h),
            Obx(
              () => ValueSlider(
                currentValue: controller.price.value,
                title: 'Max Price',
                max: 500,
                titleValue: '${controller.price.value.toStringAsFixed(0)} \$',
                onChanged: (value) {
                  controller.updatePrice(value);
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 30.h),
          child: SizedBox(
            width: double.infinity,
            height: 54.h,
            child: ElevatedButton(
              onPressed: () {
                Get.back();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD4AF74),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.r),
                ),
                elevation: 0,
              ),
              child: Text(
                'Apply Filter',
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF001A51),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
