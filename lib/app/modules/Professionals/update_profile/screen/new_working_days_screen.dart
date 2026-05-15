import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/Professionals/update_profile/controller/update_profile_controller.dart';
import 'package:frankieuka/app/modules/profile_setup/views/widgets/day_button.dart';
import 'package:frankieuka/app/modules/profile_setup/views/widgets/time_picer_field.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/utils/utils.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class NewWorkingDaysScreen extends StatelessWidget {
  NewWorkingDaysScreen({super.key});
  final UpdateProfileController controller = Get.put(UpdateProfileController());

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.bodyLarge;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        leading: Utils.backButton(),
        title: Text(
          'Working Time & Days',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            //fontSize: 32.sp,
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 24.h.verticalSpace,

              // Weekly Working Days label
              // Text(
              //   'Weekly Working Days',
              //   style: textTheme?.copyWith(
              //     fontWeight: FontWeight.w600,
              //     color: AppColors.primaryColor,
              //     fontSize: 18.sp,
              //   ),
              // ),
              16.h.verticalSpace,

              // Days Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 3.2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 12,
                ),
                itemCount: controller.daysOfWeek.length,
                itemBuilder: (context, index) {
                  final day = controller.daysOfWeek[index];
                  return Obx(
                    () => DayButton(
                      day: day,
                      isSelected: controller.isDaySelected(day),
                      onTap: () => controller.toggleDay(day),
                    ),
                  );
                },
              ),

              4.h.verticalSpace,

              // Weekly Working Hours label
              Text(
                'Weekly Working Hours',
                style: textTheme?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                  fontSize: 18.sp,
                ),
              ),
              8.h.verticalSpace,

              // Time selectors
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'From',
                          style: textTheme?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.black70,
                          ),
                        ),
                        6.h.verticalSpace,
                        Obx(
                          () => TimePickerField(
                            title: 'Select start time',
                            selectedTime: controller.startTime.value,
                            onSelected: controller.updateStartTime,
                            timeOptions: controller.generatePmTimeOptions(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  20.h.horizontalSpace,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'To',
                          style: textTheme?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.black70,
                          ),
                        ),
                        6.h.verticalSpace,
                        Obx(
                          () => TimePickerField(
                            title: 'Select end time',
                            selectedTime: controller.endTime.value,
                            onSelected: controller.updateEndTime,
                            timeOptions: controller.generatePmTimeOptions(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              100.h.verticalSpace,
              // Continue button
              Obx(
                () => Utils.primaryButton(
                  context: context,
                  title: controller.isUploading.value ? null : 'Continue',
                  child: controller.isUploading.value
                      ? CircularProgressIndicator(
                          color: AppColors.backgroundColor,
                        )
                      : null,
                  onTap: () {
                    controller.submitWorkingDays();
                  },
                ),
              ),
              40.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
