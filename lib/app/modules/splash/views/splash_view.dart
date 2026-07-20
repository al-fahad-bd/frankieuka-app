import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});
  @override
  Widget build(BuildContext context) {
    // controller.onInit();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Image.asset(
              //   "assets/images/splashScreen.jpg",
              //   height: 150.h,
              //   width: double.infinity,
              //   fit: BoxFit.cover,
              // ),
              Image.asset(
                'assets/images/spalsh_logo1.png',
                height: 200.h,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
              10.verticalSpace,
              Text(
                'Beauty. Delivered. Anytime, Anywhere.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
