import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_images.dart';
import '../../model/onboarding_data_model.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingDataModel data;

  const OnboardingPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.topCenter,
                children: [
                  SizedBox(height: 350.h, width: double.infinity),
                  Image.asset(AppImages.eclipse, fit: BoxFit.contain),
                  Positioned(
                    top: 40.h,
                    left: 0,
                    right: 0,
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Image.asset(
                            data.image,
                            height: 180.h,
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        // Title
                        Text(
                          data.title,
                          style: TextStyle(
                            fontSize: 26.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor,
                            fontFamily: 'Urbanist',
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 12.h),
                        // Subtitle
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24.w),
                          child: Text(
                            data.subtitle,
                            style: TextStyle(
                              fontSize: 15.sp,
                              color: Colors.grey.shade600,
                              fontFamily: 'Urbanist',
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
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
      },
    );
  }
}
