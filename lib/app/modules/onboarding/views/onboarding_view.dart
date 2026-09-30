import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/app/modules/onboarding/model/onboarding_data_model.dart';
import 'package:lavishly/app/modules/onboarding/views/widgets/onboarding_page.dart';
import 'package:lavishly/core/constants/app_colors.dart';
import 'package:lavishly/core/constants/app_images.dart';
import 'package:lavishly/core/utils/utils.dart';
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          Obx(() {
            if (controller.currentPage.value < pages.length - 1) {
              return Padding(
                padding: EdgeInsets.only(right: 16.w, top: 8.h, bottom: 8.h),
                child: InkWell(
                  onTap: controller.skip,
                  borderRadius: BorderRadius.circular(20.r),
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: const Color(0xFFE2E8F0),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      'Skip',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Urbanist',
                        color: const Color(0xFF0F172A),
                        height: 1.2,
                      ),
                    ),
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: [
                      SizedBox(height: 10.h),
                      Center(
                        child: Image.asset(
                          AppImages.helix,
                          width: 64.w,
                          height: 64.h,
                        ),
                      ),
                      // Page View with fixed height
                      SizedBox(
                        height: constraints.maxHeight * 0.65,
                        child: PageView.builder(
                          controller: controller.pageController,
                          onPageChanged: (index) =>
                              controller.currentPage.value = index,
                          itemCount: pages.length,
                          itemBuilder: (context, index) =>
                              OnboardingPage(data: pages[index]),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      // Page Indicator
                      Obx(
                        () => Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            pages.length,
                            (index) => AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: EdgeInsets.symmetric(horizontal: 4.w),
                              height: 6.h,
                              width: controller.currentPage.value == index
                                  ? 24.w
                                  : 8.w,
                              decoration: BoxDecoration(
                                color: controller.currentPage.value == index
                                    ? AppColors.primaryColor
                                    : Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(3.r),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 24.h),
                      // Next / Get Started Button
                      Obx(
                        () => Utils.primaryButton(
                          context: context,
                          height: 48.h,
                          textColor: AppColors.backgroundColor,
                          title:
                              controller.currentPage.value == pages.length - 1
                              ? 'Get Started'
                              : 'Next',
                          onTap: controller.nextPage,
                        ),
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
