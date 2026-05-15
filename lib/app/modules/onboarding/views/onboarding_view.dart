import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/onboarding/model/onboarding_data_model.dart';
import 'package:frankieuka/app/modules/onboarding/views/widgets/onboarding_page.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/constants/app_images.dart';
import 'package:frankieuka/core/utils/utils.dart';
import 'package:get/get.dart';
import '../../../../core/services/storage_service/storage_service.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  OnboardingView({super.key});

  final List<OnboardingDataModel> pages = [
    OnboardingDataModel(
      image: AppImages.onboarding1,
      title: 'Top Professionals',
      subtitle: 'Verified experts at your doorstep',
    ),
    OnboardingDataModel(
      image: AppImages.onboarding2,
      title: 'Safe & Secure',
      subtitle: 'All providers background-checked',
    ),
    OnboardingDataModel(
      image: AppImages.onboarding3,
      title: 'On-Demand',
      subtitle: 'Book now or schedule for later',
    ),
    OnboardingDataModel(
      image: AppImages.onboarding4,
      title: 'Quality Guaranteed',
      subtitle: 'Highly rated Professionals only',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final storage = StorageService();
    storage.markOnboardingSeen();
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    children: [
                      SizedBox(height: 20.h),
                      Padding(
                        padding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.width * 0.35,
                        ),
                        child: Image.asset(
                          AppImages.helix,
                          width: 76.w,
                          height: 76.h,
                        ),
                      ),
                      // Page View with fixed height
                      SizedBox(
                        height: constraints.maxHeight * 0.75,
                        child: PageView.builder(
                          controller: controller.pageController,
                          onPageChanged: (index) =>
                              controller.currentPage.value = index,
                          itemCount: pages.length,
                          itemBuilder: (context, index) =>
                              OnboardingPage(data: pages[index]),
                        ),
                      ),
                      // Page Indicator
                      // Obx(() => Row(
                      //   mainAxisAlignment: MainAxisAlignment.center,
                      //   children: List.generate(
                      //     pages.length,
                      //         (index) => AnimatedContainer(
                      //       duration: const Duration(milliseconds: 300),
                      //       margin: EdgeInsets.symmetric(horizontal: 4.r),
                      //       height: 4.h,
                      //       width: controller.currentPage.value == index
                      //           ? 32.w
                      //           : 16.w,
                      //       decoration: BoxDecoration(
                      //         color: controller.currentPage.value == index
                      //             ? AppColors.primaryColor
                      //             : Colors.white24,
                      //         borderRadius: BorderRadius.circular(2.r),
                      //       ),
                      //     ),
                      //   ),
                      // )),

                      // Next Button
                      Utils.primaryButton(
                        context: context,
                        height: 45.h,
                        textColor: AppColors.backgroundColor,
                        title: 'Next',
                        onTap: controller.nextPage,
                      ),
                      SizedBox(height: 30.h),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
