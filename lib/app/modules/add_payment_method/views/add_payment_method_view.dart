import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/add_payment_method/views/widgets/dotted_payment_method_card.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/utils.dart';
import '../../../routes/app_pages.dart';
import '../controllers/add_payment_method_controller.dart';

class AddPaymentMethodView extends GetView<PaymentMethodController> {
  const AddPaymentMethodView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40.h),
                Text(
                  'Add Payment Method',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Black Sans',
                  ),
                ),
                SizedBox(height: 14.h),
                Text(
                  'Add a payment method for quick and secure checkout (optional) ',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Black Sans',
                  ),
                ),
                SizedBox(height: 90.h),
                DottedPaymentMethodCard(),
                SizedBox(height: 90.h),
                Utils.primaryButton(
                  context: context,
                  title: 'Continue',
                  onTap: () {
                    Get.offAllNamed(Routes.PARENT_SCREEN);
                  },

                ),
                SizedBox(height: 10.h),
                Utils.primaryButton(
                  context: context,
                  backgroundColor: Colors.transparent,
                  borderColor: AppColors.primaryColor,
                  title: 'Skip',
                  textColor: AppColors.primaryColor,
                  onTap: () {},
                ),
                SizedBox(height: 32.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
