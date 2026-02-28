import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/utils/utils.dart';

class DottedPaymentMethodCard extends StatelessWidget {
  const DottedPaymentMethodCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        dashPattern: [6.w, 6.h],
        strokeWidth: 2.w,
        color: AppColors.primaryColor,
        radius: Radius.circular(8.r),
        padding: EdgeInsets.all(24.r),
      ),
      child: Column(
        children: [
          Container(
            width: 76.w,
            height: 76.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primaryColor,
                width: 3.w,
              ),
            ),
            child: Icon(
              Icons.location_on,
              color: AppColors.primaryColor,
              size: 44.r,
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'No payment method added',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontFamily: 'Black Sans',
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColor,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            'Add a card or digital wallet for seamless payments',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
              fontFamily: 'Black Sans',
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 32.h,),
          Utils.primaryButton(context: context,title: '+ Add Payment Method',onTap: (){}),
        ],
      ),
    );
  }
}