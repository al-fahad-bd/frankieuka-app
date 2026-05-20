import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/profile_setup/controllers/profile_setup_controller.dart';
import 'package:get/get.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/utils/utils.dart';

class ProfileSetupInputFields extends StatelessWidget {
  ProfileSetupInputFields({super.key, required this.controller});

  final ProfileSetupController controller;

  // Date mask for DD/MM/YYYY
  final dateMask = MaskTextInputFormatter(
    mask: '##/##/####',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16.h,
      children: [
        Utils.customTextField(
          context: context,
          controller: controller.fullNameController,
          radius: 25.r,
          suffixIcon: Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: UnconstrainedBox(
              child: Image.asset(
                AppIcons.client,
                color: Colors.grey,
                width: 20.w,
                height: 20.h,
              ),
            ),
          ),
          hintText: 'Full name',
        ),
        Utils.customTextField(
          context: context,
          controller: controller.phoneController,
          radius: 25.r,
          keyboardType: TextInputType.phone,
          suffixIcon: Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: UnconstrainedBox(
              child: Image.asset(
                AppIcons.mobile,
                color: Colors.grey,
                width: 20.w,
                height: 20.h,
              ),
            ),
          ),
          hintText: 'Contact number',
        ),
        Utils.customTextField(
          context: context,
          controller: controller.dateOfBirthController,
          radius: 25.r,
          keyboardType: TextInputType.number,
          inputFormatters: [dateMask],
          suffixIcon: GestureDetector(
            onTap: () async {
              DateTime initialDate = DateTime.now().subtract(const Duration(days: 365 * 18));
              final text = controller.dateOfBirthController.text.trim();
              if (text.isNotEmpty) {
                final parts = text.split('/');
                if (parts.length == 3) {
                  final day = int.tryParse(parts[0]);
                  final month = int.tryParse(parts[1]);
                  final year = int.tryParse(parts[2]);
                  if (day != null && month != null && year != null) {
                    try {
                      initialDate = DateTime(year, month, day);
                    } catch (_) {}
                  }
                }
              }
              final DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate: initialDate,
                firstDate: DateTime(1900),
                lastDate: DateTime.now(),
              );
              if (pickedDate != null) {
                final day = pickedDate.day.toString().padLeft(2, '0');
                final month = pickedDate.month.toString().padLeft(2, '0');
                final year = pickedDate.year;
                controller.dateOfBirthController.text = '$day/$month/$year';
              }
            },
            child: Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: UnconstrainedBox(
                child: Image.asset(
                  AppIcons.calender,
                  color: Colors.grey,
                  width: 20.w,
                  height: 20.h,
                ),
              ),
            ),
          ),
          hintText: 'DD/MM/YYYY',
        ),
        Obx(
          () => Utils.customDropdownContainer(
            context: context,
            popupWidth: 200.w,
            value: controller.selectedGender.value,
            items: controller.genders,
            onChanged: (value) {
              controller.selectedGender.value = value!;
            },
          ),
        ),
        Obx(
          () => Utils.customTextField(
            context: context,
            controller: controller.addressController,
            radius: 25.r,
            suffixIcon: controller.isLocationLoading.value
                ? Padding(
                    padding: EdgeInsets.all(12.r),
                    child: SizedBox(
                      width: 24.w,
                      height: 24.h,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  )
                : GestureDetector(
                    onTap: () {
                      controller.getCurrentLocation();
                    },
                    child: Padding(
                      padding: EdgeInsets.only(right: 16.w),
                      child: UnconstrainedBox(
                        child: Image.asset(
                          AppIcons.locationOutlined,
                          color: Colors.grey,
                          width: 20.w,
                          height: 20.h,
                        ),
                      ),
                    ),
                  ),
            hintText: 'Address',
          ),
        ),
        Obx(
          () => Utils.customTextField(
            context: context,
            controller: controller.passwordController,
            radius: 25.r,
            suffixIcon: GestureDetector(
              onTap: () {
                controller.togglePasswordVisibility();
              },
              child: Padding(
                padding: EdgeInsets.only(right: 16.w),
                child: UnconstrainedBox(
                  child: Image.asset(
                    controller.isPasswordVisible.value
                        ? AppIcons.password
                        : AppIcons.viewOff,
                    color: Colors.grey,
                    width: 20.w,
                    height: 20.h,
                  ),
                ),
              ),
            ),
            hintText: 'Password',
            obscureText: !controller.isPasswordVisible.value,
          ),
        ),
        Obx(
          () => Utils.customTextField(
            context: context,
            controller: controller.confirmPasswordController,
            radius: 25.r,
            suffixIcon: GestureDetector(
              onTap: () {
                controller.toggleConfirmPasswordVisibility();
              },
              child: Padding(
                padding: EdgeInsets.only(right: 16.w),
                child: UnconstrainedBox(
                  child: Image.asset(
                    controller.isConfirmPasswordVisible.value
                        ? AppIcons.password
                        : AppIcons.viewOff,
                    color: Colors.grey,
                    width: 20.w,
                    height: 20.h,
                  ),
                ),
              ),
            ),
            hintText: 'Confirm Password',
            obscureText: !controller.isConfirmPasswordVisible.value,
          ),
        ),
        Obx(
          () => Visibility(
            visible: controller.userRole.value == 'PROFESSIONAL',
            child: Column(
              spacing: 16.h,
              children: [
                Utils.customTextField(
                  context: context,
                  controller: controller.experienceController,
                  radius: 25.r,
                  keyboardType: TextInputType.number,
                  hintText: 'Experience (Years)',
                ),
                Utils.customTextField(
                  context: context,
                  controller: controller.bioController,
                  radius: 25.r,
                  maxLine: 3,
                  hintText: 'Bio',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
