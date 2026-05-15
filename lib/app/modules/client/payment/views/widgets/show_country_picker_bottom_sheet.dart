import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/payment/controllers/payment_controller.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:get/get.dart';

void showCountryPicker({required BuildContext context, PaymentController? controller}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (BuildContext context) {
      return Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(22.w),
            topRight: Radius.circular(22.w),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              margin: EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.backgroundColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Title
            Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Select Country',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontFamily: 'Black Sans',
                  color: AppColors.primaryColor
                ),
              ),
            ),

            // Country List
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: controller?.countries.length,
                itemBuilder: (context, index) {
                  final country = controller?.countries[index];
                  return Obx(() => Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        controller?.updateCountry(country);
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                        decoration: BoxDecoration(
                          color: controller?.selectedCountry.value == country
                              ? AppColors.backgroundColor
                              : Colors.transparent,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              country!,
                              style: TextStyle(
                                color: controller?.selectedCountry.value == country
                                    ? AppColors.primaryColor
                                    : AppColors.inputTextColor,
                                fontSize: 16.sp,
                                fontWeight: controller?.selectedCountry.value == country
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                              ),
                            ),
                            if (controller?.selectedCountry.value == country)
                              Icon(
                                Icons.check,
                                color: AppColors.primaryColor,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ));
                },
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      );
    },
  );
}