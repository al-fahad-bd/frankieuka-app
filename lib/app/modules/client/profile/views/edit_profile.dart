import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/shared_widgets/hexagon_avator.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/utils/utils.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: 'Cameron Williamson');
    _emailController = TextEditingController(text: 'michael.mitc@example.com');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    // Handle save action
    debugPrint('Name: ${_nameController.text}');
    debugPrint('Email: ${_emailController.text}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 30.h),
              // Profile Avatar with Plus Icon
              _buildProfileAvatar(),
              SizedBox(height:  32.h),

              // Name Field
              _buildTextField(
                controller: _nameController,
                hintText: 'Name',
              ),
              SizedBox(height: 28.h),

              // Email Field
              _buildTextField(
                controller: _emailController,
                hintText: 'Email',
              ),
              SizedBox(height: 60.h),

              // Save Button
              _buildSaveButton(),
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
        HexagonAvatar(
          imageUrl:  'https://example.com/profile.jpg',
          isAsset: false,
          borderColor: AppColors.primaryColor,
          borderWidth: 2,
          radius: 8,
          innerPadding:  8,
        ),
        Positioned(
          bottom: 0,
          child: Container(
            width: 34,
            height:  34,
            decoration: BoxDecoration(
              color:  AppColors.primaryColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.add,
              color: Colors.white,
              size: 24.sp,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
  }) {
    return TextField(
      controller:  controller,
      style: TextStyle(
        color: Colors.white,
        fontSize: 16.sp,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          color:  Colors.grey,
          fontSize: 16.sp,
        ),
        border: InputBorder. none,
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.surfaceColor,
            width: 1,
          ),
        ),
        focusedBorder:  UnderlineInputBorder(
          borderSide: BorderSide(
            color: AppColors. primaryColor,
            width: 1.5,
          ),
        ),
        suffixIcon:  Icon(
          Icons.edit,
          color: AppColors.white,
          size: 20.sp,
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 12.h),
      ),
    );
  }

  Widget _buildSaveButton() {
    return Utils.primaryButton(
      context: context,
      child: Text(
        'Save',
        style: Theme.  of(context).textTheme.displayLarge?.copyWith(
          fontSize: 18.sp,
          fontWeight: FontWeight.  w600,
          color: AppColors.backgroundColor,
        ),
      ),
      onTap: _saveProfile,
      width:   double.infinity,
      height: 50.h,
      radius: 40.r,
      backgroundColor: AppColors.primaryColor,
    );
  }
}