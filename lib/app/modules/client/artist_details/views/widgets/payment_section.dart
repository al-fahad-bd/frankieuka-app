// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:frankieuka/app/routes/app_pages.dart';
// import 'package:get/get.dart';

// import '../../../../../../core/constants/app_colors.dart';
// import '../../../../../../core/constants/app_icons.dart';

// class PaymentSection extends StatelessWidget {
//   const PaymentSection({
//     super.key,

//   });


//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final themeText = Theme.of(context).textTheme.bodyLarge;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       spacing: 12.h,
//       children: [
//         RichText(
//           text: TextSpan(
//             style: themeText?.copyWith(
//                 color: AppColors.primaryColor,
//                 fontWeight: FontWeight.w700,
//                 fontSize: 16.sp,
//                 fontFamily: 'Urbanist'),
//             children: <TextSpan>[
//               const TextSpan(text: 'Payment Method'),
//               TextSpan(
//                 text: '*',
//                 style: TextStyle(
//                     color: AppColors.appRed,
//                     fontWeight: FontWeight.w700,
//                     fontFamily: 'Urbanist'),
//               ),
//             ],
//           ),
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: List.generate(3, (index) {
//             String label = index == 0 ? 'Card' : (index == 1 ? 'Wallet' : 'Apple Pay');
//             String icon = index == 0 ? AppIcons.debitCard : (index == 1 ? AppIcons.profile : AppIcons.debitCard); // Just placeholders
            
//             return GestureDetector(
//               onTap: () {
//                 Get.toNamed(Routes.PAYMENT);
//               },
//               child: Container(
//                 width: 105.w,
//                 padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
//                 decoration: BoxDecoration(
//                   color: isDark ? AppColors.surfaceColor : Colors.white,
//                   borderRadius: BorderRadius.circular(16.r),
//                   border: Border.all(
//                       color: index == 0
//                           ? AppColors.primaryColor
//                           : (isDark ? Colors.transparent : const Color(0xFFDCE2E9))),
//                   boxShadow: isDark
//                       ? null
//                       : [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.05),
//                             blurRadius: 10,
//                             offset: const Offset(0, 4),
//                           )
//                         ],
//                 ),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   spacing: 6.h,
//                   children: [
//                     Image.asset(
//                       icon,
//                       width: 28.w,
//                       height: 28.h,
//                       color: isDark ? Colors.white : const Color(0xFF001A51),
//                     ),
//                     Text(
//                       label,
//                       style: themeText?.copyWith(
//                           color: isDark ? Colors.white : const Color(0xFF001A51),
//                           fontFamily: 'Urbanist',
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w600),
//                     )
//                   ],
//                 ),
//               ),
//             );
//           }),
//         ),
//       ],
//     );
//   }
// }