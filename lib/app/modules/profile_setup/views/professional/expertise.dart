import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/utils/utils.dart';
import 'package:get/get.dart';

import '../../controllers/expertise_controller.dart';

class ExpertiseView extends GetView<ExpertiseController> {
  const ExpertiseView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        leading: Utils.backButton(),
        title: Text(
          'Expertise',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            // fontSize: 32.sp,
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w700,
            fontFamily: 'Black Sans',
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              16.h.verticalSpace,
              GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.4,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                ),
                itemCount: controller.expertiseItems.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Obx(() {
                    final item = controller.expertiseItems[index];
                    final isSelected = controller.selectedIndexes.contains(
                      index,
                    );
                    return GestureDetector(
                      onTap: () {
                        // controller.changeSelectedIndex(index);
                        controller.toggleSelectedIndex(index);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 228, 224, 224),
                          border: Border.all(
                            color: isSelected
                                 ? AppColors.primaryColor
                                 : AppColors.white,
                            //color: AppColors.appGrey,
                            width: 2.w,
                          ),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              item.icon,
                              width: 42.w,
                              height: 42.h,
                              color: isSelected ? AppColors.primaryColor : null,
                              //color: AppColors.primaryColor,
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              item.title,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Black Sans',
                                    // color: isSelected
                                    //     ? AppColors.primaryColor
                                    //     : AppColors.subTitleColor,
                                    color: AppColors.primaryColor,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    );
                  });
                },
              ),

              // 24.h.verticalSpace,
              Obx(
                () => Utils.primaryButton(
                  context: context,
                  title: controller.isLoading.value ? null : 'Continue',
                  child: controller.isLoading.value
                      ? CircularProgressIndicator(
                          color: AppColors.backgroundColor,
                        )
                      : null,
                  onTap: () {
                    controller.submitExpertise();
                  },
                ),
              ),
              32.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
