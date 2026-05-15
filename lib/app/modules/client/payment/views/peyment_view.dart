import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/payment/views/widgets/payment_input_fields.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/constants/app_images.dart';
import 'package:frankieuka/core/utils/utils.dart';

import 'package:get/get.dart';

import '../controllers/payment_controller.dart';

class PaymentView extends GetView<PaymentController> {
  const PaymentView({super.key});
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.bodyLarge?.copyWith(
      fontWeight: FontWeight.w700,
      fontFamily: 'Black Sans',
      color: AppColors.primaryColor
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading:  Utils.backButton(iconColor: AppColors.white),  
          title: Text('Payment Method',style: textTheme?.copyWith(color: AppColors.white),),
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h,),
              Align(
                  alignment: Alignment.center,
                  child: Image.asset(AppImages.stripeLogo,width: 96.w,height: 40.h,)),
              SizedBox(height: 34.h,),
          
              /// payment form: takes payment info
              PaymentInputFields( controller: controller),
            ],
          ),
        ),
      ),
    );
  }
}


