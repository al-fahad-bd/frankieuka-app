import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:get/get.dart';

class ServiceCard extends StatelessWidget {
  final String title;
  final String description;
  final String price;
  final String duration;
  final String? currency;
  final List<String> availableAt;
  final RxBool isActive;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final ValueChanged<bool> onToggle;

  const ServiceCard({
    super.key,
    required this.title,
    required this.description,
    required this.price,
    required this.duration,
    required this.availableAt,
    required this.isActive,
    this.onEdit,
    this.onDelete,
    required this.onToggle,
    this.currency,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Container(
        decoration: BoxDecoration(
          // color: AppColors.surfaceColor.withAlpha(100),
          color: Colors.white.withAlpha(20),
          border: Border.all(color: AppColors.surfaceColor),
          borderRadius: BorderRadius.circular(12.r),
        ),
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        // style: Theme.of(context).textTheme.titleMedium
                        //     ?.copyWith(color: AppColors.white),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.black,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        description,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.appGrey,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onEdit,
                  icon: Icon(
                    Icons.edit_outlined,
                    color: AppColors.black,
                    size: 24.sp,
                  ),
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: Icon(
                    Icons.delete_outline,
                    color: Color(0xFFFE457C),
                    size: 24.sp,
                  ),
                ),
              ],
            ),

            SizedBox(height: 8.h),

            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.surfaceColor),
                borderRadius: BorderRadius.circular(12.r),
              ),
              padding: EdgeInsets.all(12.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Text(
                      //   price,
                      //   style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      //     color: AppColors.black,
                      //     fontSize: 16.sp,
                      //   ),
                      // ),
                      Text(
                        currency != null && currency!.isNotEmpty
                            ? '$price ${currency!.toUpperCase()}'
                            : price,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.black,
                          fontSize: 16.sp,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Icon(
                        Icons.access_time,
                        color: Color(0xFF5094FF),
                        size: 18.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        duration,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.black,
                          fontSize: 16.sp,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 4.h),

                  Text(
                    'Available At',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.appGrey,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  SizedBox(height: 8.h),

                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: availableAt.map((item) {
                      return Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceColor,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              'assets/icons/check.png',
                              width: 14.w,
                              height: 14.h,
                              color: AppColors.white,
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              item,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: AppColors.white,
                                    fontSize: 13.sp,
                                  ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            SizedBox(height: 4.h),

            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isActive.value ? 'Active' : 'Inactive',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: isActive.value
                          ? Color(0xFF00C950)
                          : AppColors.appGrey,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ),
                  Switch(
                    value: isActive.value,
                    onChanged: onToggle,
                    activeThumbColor: AppColors.white,
                    activeTrackColor: AppColors.primaryColor,
                    inactiveThumbColor: AppColors.appGrey,
                    inactiveTrackColor: AppColors.appGrey.withAlpha(100),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
