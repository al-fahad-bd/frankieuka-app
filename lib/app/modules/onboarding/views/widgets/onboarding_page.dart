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
                children: [
                  // Align(
                  //   alignment: Alignment.topCenter,
                  //   child: Container(
                  //     width: double.infinity,
                  //     height: constraints.maxHeight * 0.85,
                  //     decoration: BoxDecoration(
                  //       image: DecorationImage(
                  //         image: AssetImage(AppImages.eclipse,),
                  //         fit: BoxFit.cover,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  SizedBox(height: 350.h, width: double.infinity),
                  Image.asset(AppImages.eclipse),
                  Positioned(
                    top: 50.h,
                    left: 0,
                    right: 0,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Image.asset(data.image),
                        ),
                        SizedBox(height: 16.h),
                        // Title
                        Text(
                          data.title,
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                fontSize: 29.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryColor,
                                fontFamily: 'Black Sans',
                              ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 16.h),
                        // Subtitle
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Text(
                            data.subtitle,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: const Color.fromARGB(255, 34, 13, 13),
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
