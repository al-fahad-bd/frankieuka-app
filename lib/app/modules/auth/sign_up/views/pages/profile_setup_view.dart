// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:frankieuka/app/modules/auth/sign_up/views/widgets/terms_checkbox_widget.dart';
// import 'package:frankieuka/core/utils/utils.dart';
// import 'package:get/get.dart';
// import '../../../../../../core/constants/app_colors.dart';
// import '../../../../../../core/constants/app_icons.dart';
// import '../../../../../routes/app_pages.dart';
// import '../../controllers/sign_up_controller.dart';
// import '../widgets/profile_setup_input_fields.dart';
//
// class ProfileSetupView extends GetView<SignUpController> {
//   const ProfileSetupView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: Utils.backButton(
//           onTapAction: (){
//             Get.offAllNamed(Routes.PARENT_SCREEN);
//           }
//         ),
//         backgroundColor: AppColors.backgroundColor,
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 20.w),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SizedBox(height: 16.h),
//                 Text(
//                   'Profile Setup',
//                   style: Theme.of(context).textTheme.headlineLarge?.copyWith(
//                     fontSize: 32.sp,
//                     fontWeight: FontWeight.w700,
//                     fontFamily: 'Black Sans',
//                     color: AppColors.primaryColor,
//                   ),
//                 ),
//                 SizedBox(height: 56.h),
//                 ProfileSetupInputFields(controller: controller),
//                 SizedBox(height: 16.h),
//                 TermsCheckboxWidget(controller: controller),
//                 SizedBox(height: 50.h),
//                 Utils.primaryButton(
//                   context: context,
//                   title: 'Continue',
//                   backgroundColor: AppColors.primaryColor,
//                   height: 45.h,
//                   onTap: () {
//                     Get.offAllNamed(Routes.ENABLE_LOCATION);
//                   },
//                 ),
//                 SizedBox(height: 56.h),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
