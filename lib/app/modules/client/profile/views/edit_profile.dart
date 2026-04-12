import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/profile/controllers/profile_controller.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/utils/utils.dart';
import 'package:get/get.dart';

class EditProfile extends GetView<ProfileController> {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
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
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : const Color(0xFF2B3A67),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),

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

              // Date of Birth
              _buildDatePicker(context, isDark),
              SizedBox(height: 12.h),

              // Select Gender
              _buildGenderDropdown(context, isDark),
              // SizedBox(height: 12.h),

              // // House address
              // _buildCustomTextField(
              //   controller: controller.addressController,
              //   hintText: 'House address',
              //   suffixIcon: Icons.location_on_outlined,
              //   isDark: isDark,
              // ),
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
      fit: StackFit.loose,
      children: [
        Obx(() {
          final client = controller.homeController.clientData.value?.data;
          final pickedImage = controller.selectedImage.value;

          return Container(
            width: 110.w,
            height: 110.w,
            padding: EdgeInsets.all(4.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primaryColor, width: 2),
            ),
            child: ClipOval(
              child: pickedImage != null
                  ? Image.file(pickedImage, fit: BoxFit.cover)
                  : (client?.profileImage == null ||
                        client!.profileImage!.isEmpty)
                  ? Image.asset('assets/images/profile.png', fit: BoxFit.cover)
                  : Image.network(
                      client.profileImage!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(Icons.person),
                    ),
            ),
          );
        }),
        Positioned(
          bottom: -5.h,
          child: GestureDetector(
            onTap: () => controller.pickImage(),
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(Icons.add, color: Colors.white, size: 24.sp),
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
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : const Color(0xFFEBEBEB),
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(
          color: isDark ? Colors.white : Colors.black87,
          fontSize: 16.sp,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: isDark ? Colors.grey[400] : const Color(0xFF6B6B6B),
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 18.h,
          ),
          suffixIcon: Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: Icon(
              suffixIcon,
              color: isDark ? Colors.white70 : const Color(0xFF2B3A67),
              size: 24.sp,
            ),
          ),
          suffixIconConstraints: BoxConstraints(
            minWidth: 44.w,
            minHeight: 44.w,
          ),
        ),
      ),
    );
  }

  Widget _buildDatePicker(BuildContext context, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : const Color(0xFFEBEBEB),
        borderRadius: BorderRadius.circular(30.r),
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
          );
          if (pickedDate != null) {
            String formattedDate =
                "${pickedDate.day.toString().padLeft(2, '0')}/${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year}";
            controller.dobController.text = formattedDate;
          }
        },
        style: TextStyle(
          color: isDark ? Colors.white : Colors.black87,
          fontSize: 16.sp,
        ),
        decoration: InputDecoration(
          hintText: 'Date of Birth',
          hintStyle: TextStyle(
            color: isDark ? Colors.grey[400] : const Color(0xFF6B6B6B),
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 18.h,
          ),
          suffixIcon: Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: Icon(
              Icons.calendar_today_outlined,
              color: isDark ? Colors.white70 : const Color(0xFF2B3A67),
              size: 24.sp,
            ),
          ),
          suffixIconConstraints: BoxConstraints(
            minWidth: 44.w,
            minHeight: 44.w,
          ),
        ),
      ),
    );
  }

  Widget _buildGenderDropdown(BuildContext context, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : const Color(0xFFEBEBEB),
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: TextField(
        controller: controller.genderController,
        readOnly: true,
        onTap: () => _showGenderBottomSheet(context, isDark),
        style: TextStyle(
          color: isDark ? Colors.white : Colors.black87,
          fontSize: 16.sp,
        ),
        decoration: InputDecoration(
          hintText: 'Select Gender',
          hintStyle: TextStyle(
            color: isDark ? Colors.grey[400] : const Color(0xFF6B6B6B),
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 18.h,
          ),
          suffixIcon: Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: Icon(
              Icons.arrow_drop_down,
              color: isDark ? Colors.white70 : const Color(0xFF2B3A67),
              size: 24.sp,
            ),
          ),
          suffixIconConstraints: BoxConstraints(
            minWidth: 44.w,
            minHeight: 44.w,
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
                  color: isDark ? Colors.grey[700] : Colors.grey[300],
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Select Gender',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : const Color(0xFF2B3A67),
                ),
              ),
              SizedBox(height: 16.h),
              _buildGenderOption('Male', context, isDark),
              Divider(
                height: 1,
                color: isDark ? Colors.white10 : Colors.grey[200],
              ),
              _buildGenderOption('Female', context, isDark),
              SizedBox(height: 20.h),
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
      child: Text(
        'Update',
        style: Theme.of(context).textTheme.displayLarge?.copyWith(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.backgroundColor,
        ),
      ),
      onTap: () => controller.updateProfile(),
      width: double.infinity,
      height: 50.h,
      radius: 40.r,
      backgroundColor: AppColors.primaryColor,
    );
  }
}
