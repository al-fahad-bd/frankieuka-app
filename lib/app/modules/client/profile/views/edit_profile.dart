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
        leading: Utils.backButton(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 30.h),
              // Profile Avatar with Plus Icon
              _buildProfileAvatar(),
              SizedBox(height: 32.h),

              // Name Field
              _buildTextField(
                context: context,
                controller: controller.nameController,
                hintText: 'Name',
                isDark: isDark,
              ),
              SizedBox(height: 28.h),

              // Email Field
              _buildTextField(
                context: context,
                controller: controller.emailController,
                hintText: 'Email',
                readOnly: true,
                isDark: isDark,
              ),
              SizedBox(height: 60.h),

              // Save Button
              Obx(
                () => controller.isLoading.value
                    ? const CircularProgressIndicator(
                        color: AppColors.primaryColor,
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

  Widget _buildTextField({
    required BuildContext context,
    required TextEditingController controller,
    required String hintText,
    required bool isDark,
    bool readOnly = false,
  }) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      style: TextStyle(
        color: isDark ? Colors.white : Colors.black,
        fontSize: 16.sp,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey, fontSize: 16.sp),
        border: InputBorder.none,
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.surfaceColor, width: 1),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.primaryColor, width: 1.5),
        ),
        suffixIcon: readOnly
            ? null
            : Icon(
                Icons.edit,
                color: isDark ? AppColors.white : AppColors.black,
                size: 20.sp,
              ),
        contentPadding: EdgeInsets.symmetric(vertical: 12.h),
      ),
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    return Utils.primaryButton(
      context: context,
      child: Text(
        'Save',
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
