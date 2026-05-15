import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/profile_setup/controllers/profile_setup_controller.dart';
import 'package:get/get.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../shared_widgets/circle_avator.dart';

class ProfileImageSetupSection extends StatelessWidget {
  const ProfileImageSetupSection({
    super.key, required this.controller,
  });

  final ProfileSetupController controller;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(height: 94.h,),
        Obx(()=>Center(child: CircleAvator(imageFile: controller.selectedImage.value ,))),
        Positioned(
          left:MediaQuery.of(context).size.width/2 - 44,
          right: MediaQuery.of(context).size.width/2 - 44,
          bottom: 0,
          child: GestureDetector(
            onTap: (){
              controller.pickImage();
              debugPrint('\n\n === profile image picker added');
            },
            child: Container(
              width: 34.w,
              height: 30.h,
              decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius:BorderRadius.circular(8.r)
              ),
              child: Icon(Icons.add,color: AppColors.white,),
            ),
          ),
        )
      ],
    );
  }
}