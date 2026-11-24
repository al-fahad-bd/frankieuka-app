import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/app/modules/client/profile/controllers/profile_controller.dart';
import 'package:lavishly/core/constants/app_colors.dart';
import 'package:lavishly/core/utils/utils.dart';
import 'package:get/get.dart';

class EditProfile extends GetView<ProfileController> {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Utils.backButton(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Profile Update',
                style: TextStyle(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w800,
                  fontFamily: 'Urbanist',
                  letterSpacing: -0.5,
                  color: isDark ? Colors.white : const Color(0xFF001A51),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),

              // Profile Avatar with Plus Icon
              _buildProfileAvatar(),
              SizedBox(height: 12.h),

              // Full name
              _buildCustomTextField(
                controller: controller.nameController,
                hintText: 'Full name',
                suffixIcon: Icons.person_outline,
                isDark: isDark,
              ),
              SizedBox(height: 12.h),

              // Contact number
              _buildCustomTextField(
                controller: controller.phoneController,
                hintText: 'Contact number',
                suffixIcon: Icons.phone_android_outlined,
                isDark: isDark,
              ),
              SizedBox(height: 12.h),

              // Address
              Obx(
                () => _buildCustomTextField(
                  controller: controller.addressController,
                  hintText: 'Address',
                  suffixIcon: Icons.location_on_outlined,
                  isDark: isDark,
                  onChanged: controller.onAddressChanged,
                  isLoadingSuffix: controller.isDetectingLocation.value,
                  onSuffixIconTap: () => controller.fetchCurrentLocation(),
                ),
              ),
              Obx(() {
                if (controller.locationSuggestions.isEmpty) {
                  return const SizedBox.shrink();
                }
                return Container(
                  margin: EdgeInsets.only(top: 4.h, bottom: 6.h),
                  constraints: BoxConstraints(maxHeight: 180.h),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1F3265) : Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.08)
                          : const Color(0xFFDCE2E9),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: ListView.separated(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: controller.locationSuggestions.length,
                      separatorBuilder: (context, index) => Divider(
                        height: 1,
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.08)
                            : const Color(0xFFE5E7EB),
                      ),
                      itemBuilder: (context, index) {
                        final suggestion = controller.locationSuggestions[index];
                        return ListTile(
                          dense: true,
                          visualDensity: VisualDensity.compact,
                          leading: Icon(
                            Icons.location_on_outlined,
                            color: const Color(0xFFCCA76A),
                            size: 18.r,
                          ),
                          title: Text(
                            suggestion.displayName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontFamily: 'Urbanist',
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF001A51),
                            ),
                          ),
                          onTap: () {
                            FocusScope.of(context).unfocus();
                            controller.selectLocationSuggestion(suggestion);
                          },
                        );
                      },
                    ),
                  ),
                );
              }),
              SizedBox(height: 12.h),

              // Date of Birth
              _buildDatePicker(context, isDark),
              SizedBox(height: 12.h),

              // Select Gender
              _buildGenderDropdown(context, isDark),

              SizedBox(height: 60.h),

              // Save Button
              Obx(
                () => controller.isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        ),
                      )
                    : _buildSaveButton(context),
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileAvatar() {
    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        Obx(() {
          final client = controller.homeController.clientData.value?.data;
          final pickedImage = controller.selectedImage.value;

          return Container(
            width: 120.w,
            height: 120.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primaryColor.withValues(alpha: 0.4),
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryColor.withValues(alpha: 0.15),
                  blurRadius: 15,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.all(4.r),
              child: ClipOval(
                child: pickedImage != null
                    ? Image.file(pickedImage, fit: BoxFit.cover)
                    : (client?.profileImage == null ||
                          client!.profileImage!.isEmpty)
                    ? Image.asset(
                        'assets/images/profile.png',
                        fit: BoxFit.cover,
                      )
                    : Image.network(
                        client.profileImage!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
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
          bottom: 5.h,
          right: (1.sw - 120.w) / 2 + 5.w, // Center adjustment
          child: GestureDetector(
            onTap: () => controller.pickImage(),
            child: Container(
              width: 36.w,
              height: 36.w,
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
    );
  }

  Widget _buildCustomTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData suffixIcon,
    required bool isDark,
    VoidCallback? onSuffixIconTap,
    bool isLoadingSuffix = false,
    ValueChanged<String>? onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF1F3265).withValues(alpha: 0.3)
            : const Color(0xFFF0F2F5),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : const Color(0xFFDCE2E9),
          width: 1,
        ),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: TextStyle(
          color: isDark ? Colors.white : const Color(0xFF001A51),
          fontSize: 15.sp,
          fontFamily: 'Urbanist',
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: isDark ? Colors.white38 : const Color(0xFF717182),
            fontSize: 15.sp,
            fontFamily: 'Urbanist',
            fontWeight: FontWeight.w400,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: 16.h,
          ),
          suffixIcon: isLoadingSuffix
              ? Padding(
                  padding: EdgeInsets.all(12.r),
                  child: SizedBox(
                    width: 16.r,
                    height: 16.r,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFFCCA76A),
                      ),
                    ),
                  ),
                )
              : (onSuffixIconTap != null
                  ? IconButton(
                      icon: Icon(
                        suffixIcon,
                        color: const Color(0xFFCCA76A),
                        size: 20.r,
                      ),
                      onPressed: onSuffixIconTap,
                    )
                  : Icon(
                      suffixIcon,
                      color: isDark ? Colors.white38 : const Color(0xFF717182),
                      size: 20.r,
                    )),
        ),
      ),
    );
  }

  Widget _buildDatePicker(BuildContext context, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF1F3265).withValues(alpha: 0.3)
            : const Color(0xFFF0F2F5),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : const Color(0xFFDCE2E9),
          width: 1,
        ),
      ),
      child: TextField(
        controller: controller.dobController,
        readOnly: true,
        onTap: () async {
          DateTime? pickedDate = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(1900),
            lastDate: DateTime.now(),
            builder: (context, child) {
              return Theme(
                data: Theme.of(context).copyWith(
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: AppColors.primaryColor,
                    primary: AppColors.primaryColor,
                    onPrimary: Colors.white,
                    surface: isDark ? const Color(0xFF1E3A5F) : Colors.white,
                  ),
                ),
                child: child!,
              );
            },
          );
          if (pickedDate != null) {
            String formattedDate =
                "${pickedDate.day.toString().padLeft(2, '0')}/${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year}";
            controller.dobController.text = formattedDate;
          }
        },
        style: TextStyle(
          color: isDark ? Colors.white : const Color(0xFF001A51),
          fontSize: 15.sp,
          fontFamily: 'Urbanist',
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: 'Date of Birth',
          hintStyle: TextStyle(
            color: isDark ? Colors.white38 : const Color(0xFF717182),
            fontSize: 15.sp,
            fontFamily: 'Urbanist',
            fontWeight: FontWeight.w400,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: 16.h,
          ),
          suffixIcon: Icon(
            Icons.calendar_today_outlined,
            color: isDark ? Colors.white38 : const Color(0xFF717182),
            size: 20.r,
          ),
        ),
      ),
    );
  }

  Widget _buildGenderDropdown(BuildContext context, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF1F3265).withValues(alpha: 0.3)
            : const Color(0xFFF0F2F5),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : const Color(0xFFDCE2E9),
          width: 1,
        ),
      ),
      child: TextField(
        controller: controller.genderController,
        readOnly: true,
        onTap: () => _showGenderBottomSheet(context, isDark),
        style: TextStyle(
          color: isDark ? Colors.white : const Color(0xFF001A51),
          fontSize: 15.sp,
          fontFamily: 'Urbanist',
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: 'Select Gender',
          hintStyle: TextStyle(
            color: isDark ? Colors.white38 : const Color(0xFF717182),
            fontSize: 15.sp,
            fontFamily: 'Urbanist',
            fontWeight: FontWeight.w400,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: 16.h,
          ),
          suffixIcon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: isDark ? Colors.white38 : const Color(0xFF717182),
            size: 24.r,
          ),
        ),
      ),
    );
  }

  void _showGenderBottomSheet(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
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
                  color: isDark ? Colors.white10 : Colors.grey[300],
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(height: 24.h),
              Text(
                'Select Gender',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Urbanist',
                  color: isDark ? Colors.white : const Color(0xFF001A51),
                ),
              ),
              SizedBox(height: 24.h),
              _buildGenderOption('Male', context, isDark),
              Divider(
                height: 1,
                color: isDark
                    ? Colors.white.withValues(alpha: 0.05)
                    : const Color(0xFFF0F2F5),
              ),
              _buildGenderOption('Female', context, isDark),
              SizedBox(height: 32.h),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGenderOption(String title, BuildContext context, bool isDark) {
    return ListTile(
      title: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16.sp,
          color: isDark ? Colors.white : Colors.black87,
        ),
      ),
      onTap: () {
        controller.genderController.text = title;
        Navigator.pop(context);
      },
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    return Utils.primaryButton(
      context: context,
      title: 'Update Profile',
      onTap: () => controller.updateProfile(),
      width: double.infinity,
      height: 52.h,
      radius: 14.r,
      backgroundColor: AppColors.primaryColor,
      textColor: Colors.white,
      fontSize: 16.sp,
    );
  }
}
