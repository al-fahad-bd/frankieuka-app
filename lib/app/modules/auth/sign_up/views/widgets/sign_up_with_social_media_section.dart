import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/core/constants/app_colors.dart';

import 'package:get/get.dart';
import 'package:lavishly/app/modules/auth/sign_in/controllers/sign_in_controller.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/utils/utils.dart';


class SignUpWithSocialMediaSection extends StatelessWidget {
  const SignUpWithSocialMediaSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 16.h,
      children: [
        Utils.primaryButton(
            context: context,
            onTap: (){},
            height: 44.h,
            radius: 8.r,
            backgroundColor: Colors.transparent,
            borderColor: AppColors.strokeColor,
            child: Row(
              spacing: 10.w,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(AppIcons.apple,width: 24.w,height:24.h,),
                Text('Sign up with Apple',style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Black Sans',
                    color: AppColors.white
                ))
              ],
            )
        ),
        Utils.primaryButton(
            context: context,
            height: 44.h,
            onTap: () {
              final signInController = Get.isRegistered<SignInController>()
                  ? Get.find<SignInController>()
                  : Get.put(SignInController());
              signInController.signInWithGoogle();
            },
            radius: 8.r,
            backgroundColor: Colors.transparent,
            borderColor: AppColors.strokeColor,
            child: Row(
              spacing: 10.w,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(AppIcons.google,width: 24.w,height:24.h),
                Text('Sign up with Google',style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Black Sans',
                  color: AppColors.white
                ))
              ],
            )
        ),
        Utils.primaryButton(
            context: context,
            onTap: (){},
            height: 44.h,
            radius: 8.r,
            backgroundColor: Colors.transparent,
            borderColor: AppColors.strokeColor,
            child: Row(
              spacing: 10.w,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(AppIcons.facebook,width: 24.w,height:24.h,),
                Text('Sign up with Facebook',style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Black Sans',
                    color: AppColors.white
                ))
              ],
            )
        ),
      ],
    );
  }
}