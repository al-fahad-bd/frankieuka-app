import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/utils/utils.dart';

class AllowLocationCard extends StatelessWidget {
  const AllowLocationCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.primaryColor, width: 2.w),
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
            'Enable your location',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontFamily: 'Black Sans',
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColor,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            'Please allow to use your location to show nearby services on the map.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
              fontFamily: 'Black Sans',
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 32.h,),
          Utils.primaryButton(context: context,title: 'Allow',width: 95.w,onTap: (){}),
        ],
      ),
    );
  }
}