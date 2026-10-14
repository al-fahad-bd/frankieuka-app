import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/core/constants/app_colors.dart';
import 'package:get/get.dart';
import '../controller/update_profile_controller.dart';

class UpdateProfile extends GetView<UpdateProfileController> {
  UpdateProfile({super.key});
  @override
  final UpdateProfileController controller = Get.put(UpdateProfileController());

  @override
  Widget build(BuildContext context) {
    // Ensures the controller is available even if unassigned to a standard route binding
    Get.put(UpdateProfileController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadProfileDataIfNeeded();
    });

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: AppColors.primaryColor,
            size: 24.sp,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Profile Update',
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isProfileLoading.value &&
              controller.nameController.text.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryColor,
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => controller.fetchProfile(),
            color: AppColors.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 16.h),

                  // Profile Avatar
                  _buildProfileAvatar(),
                  SizedBox(height: 20.h),

                  _buildCustomTextField(
                    controller: controller.nameController,
                    hintText: 'Full name',
                    suffixIcon: Icons.person_outline,
                  ),
                  SizedBox(height: 12.h),

                  _buildCustomTextField(
                    controller: controller.phoneController,
                    hintText: 'Contact number',
                    suffixIcon: Icons.phone_android_outlined,
                  ),
                  SizedBox(height: 12.h),

                  _buildCustomTextField(
                    controller: controller.dobController,
                    hintText: 'DD/MM/YYYY',
                    suffixIcon: Icons.calendar_today_outlined,
                    readOnly: true,
                    onTap: () async {
                      DateTime initial = DateTime(2000, 1, 1);
                      if (controller.dobController.text.isNotEmpty &&
                          controller.dobController.text.contains('/')) {
                        try {
                          List<String> parts =
                              controller.dobController.text.split('/');
                          if (parts.length == 3) {
                            int day = int.parse(parts[0]);
                            int month = int.parse(parts[1]);
                            int year = int.parse(parts[2]);
                            initial = DateTime(year, month, day);
                          }
                        } catch (_) {}
                      }
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: initial.isAfter(DateTime.now())
                            ? DateTime.now()
                            : initial,
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                      );
                      if (pickedDate != null) {
                        controller.dobController.text =
                            "${pickedDate.day.toString().padLeft(2, '0')}/${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year}";
                      }
                    },
                  ),
                  SizedBox(height: 12.h),

                  _buildCustomTextField(
                    controller: controller.genderController,
                    hintText: 'Select gender',
                    suffixIcon: Icons.keyboard_arrow_down,
                    readOnly: true,
                    onTap: () => _showGenderBottomSheet(context),
                  ),
                  SizedBox(height: 12.h),

                  Obx(
                    () => _buildCustomTextField(
                      controller: controller.addressController,
                      hintText: 'Address',
                      suffixIcon: Icons.location_on_outlined,
                      onSuffixTap: () => controller.fetchCurrentLocation(),
                      isSuffixLoading: controller.isLocationLoading.value,
                    ),
                  ),
                  SizedBox(height: 12.h),

                  _buildCustomTextField(
                    controller: controller.experienceController,
                    hintText: 'Experience (Years)',
                  ),
                  SizedBox(height: 12.h),

                  _buildCustomTextField(
                    controller: controller.bioController,
                    hintText: 'Bio',
                  ),
                  SizedBox(height: 40.h),

                  SizedBox(
                    width: double.infinity,
                    height: 50.h,
                    child: ElevatedButton(
                      onPressed: () {
                        controller.updateProfile();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                      ),
                      child: Obx(
                        () => controller.isLoading.value
                            ? const CircularProgressIndicator(color: Colors.white)
                            : Text(
                                'Continue',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildProfileAvatar() {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Obx(() {
            final pickedImage = controller.selectedImage.value;
            final existingImage = controller.existingProfileImageUrl.value;

            return Container(
              width: 110.w,
              height: 110.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primaryColor.withValues(alpha: 0.4),
                  width: 3,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryColor.withValues(alpha: 0.15),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.all(3.r),
                child: ClipOval(
                  child: pickedImage != null
                      ? Image.file(pickedImage, fit: BoxFit.cover)
                      : (existingImage.isNotEmpty)
                          ? Image.network(
                              existingImage,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Icon(
                                Icons.person,
                                size: 50,
                                color: AppColors.primaryColor,
                              ),
                            )
                          : Container(
                              color: const Color(0xFFF7F8FA),
                              child: const Icon(
                                Icons.person,
                                size: 50,
                                color: AppColors.primaryColor,
                              ),
                            ),
                ),
              ),
            );
          }),
          Positioned(
            bottom: 0,
            right: 0,
            child: GestureDetector(
              onTap: () => controller.pickImage(),
              child: Container(
                width: 34.w,
                height: 34.w,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.camera_alt_outlined,
                  color: Colors.white,
                  size: 18.r,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }



  Widget _buildCustomTextField({
    required TextEditingController controller,
    required String hintText,
    IconData? suffixIcon,
    bool readOnly = false,
    VoidCallback? onTap,
    bool isHidden = false,
    VoidCallback? onSuffixTap,
    bool isSuffixLoading = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FA),
        borderRadius: BorderRadius.circular(30.r),
        border: Border.all(color: const Color(0xFFE8EBF0), width: 1.5),
      ),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
        obscureText: isHidden,
        style: TextStyle(color: Colors.black87, fontSize: 15.sp),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: const Color(0xFF9E9E9E),
            fontSize: 15.sp,
            fontWeight: FontWeight.w400,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 12.h,
          ),
          suffixIcon: suffixIcon != null
              ? GestureDetector(
                  onTap: isSuffixLoading ? null : onSuffixTap,
                  child: Padding(
                    padding: EdgeInsets.only(right: 16.w),
                    child: isSuffixLoading
                        ? SizedBox(
                            width: 24.sp,
                            height: 24.sp,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.primaryColor,
                            ),
                          )
                        : Icon(
                            suffixIcon,
                            color: AppColors.inputTextColor,
                            size: 24.sp,
                          ),
                  ),
                )
              : null,
          suffixIconConstraints: suffixIcon != null
              ? BoxConstraints(minWidth: 44.w, minHeight: 44.w)
              : null,
        ),
      ),
    );
  }

  void _showGenderBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (BuildContext context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 12.h),
              Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Select Gender',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
              SizedBox(height: 16.h),
              _buildGenderOption('Male', context),
              Divider(height: 1, color: Colors.grey[200]),
              _buildGenderOption('Female', context),
              SizedBox(height: 20.h),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGenderOption(String title, BuildContext context) {
    return ListTile(
      title: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16.sp, color: Colors.black87),
      ),
      onTap: () {
        controller.genderController.text = title;
        Navigator.pop(context);
      },
    );
  }
}
