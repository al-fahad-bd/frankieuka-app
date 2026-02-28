import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_colors.dart';

import 'package:get/get.dart';

import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});
  @override
  Widget build(BuildContext context) {
    // controller.onInit();
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Lavishly',style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontSize: 48.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryColor,
              fontFamily: 'Black Sans'
            ),),
            Text('Beauty. Delivered. Anytime, Anywhere.'),
          ],
        ),
      )
    );
  }
}
