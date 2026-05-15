import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/enable_location/views/widgets/allow_location_card.dart';
import 'package:frankieuka/app/routes/app_pages.dart';
import 'package:frankieuka/core/constants/app_colors.dart';

import 'package:get/get.dart';

import '../../../../core/utils/utils.dart';
import '../controllers/enable_location_controller.dart';

class EnableLocationView extends GetView<EnableLocationController> {
  const EnableLocationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40.h),
                Text(
                  'Add your current address',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Black Sans',
                  ),
                ),
                SizedBox(height: 14.h),
                Text(
                  'Add your current address for view your nearby Beauty Expert ',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Black Sans',
                  ),
                ),
                SizedBox(height: 90.h),
                AllowLocationCard(),
                SizedBox(height: 90.h),
                Utils.primaryButton(
                  context: context,
                  title: 'Continue',
                  onTap: () {
                    Get.toNamed(Routes.PAYMENT_METHOD);
                  },
                ),
                SizedBox(height: 10.h),
                Utils.primaryButton(
                  context: context,
                  backgroundColor: Colors.transparent,
                  borderColor: AppColors.primaryColor,
                  title: 'Skip',
                  textColor: AppColors.primaryColor,
                  onTap: () {

                  },
                ),
                SizedBox(height: 32.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
