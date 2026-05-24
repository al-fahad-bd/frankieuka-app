// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:frankieuka/app/modules/Professionals/update_profile/controller/update_profile_controller.dart';
// import 'package:frankieuka/core/constants/app_colors.dart';
// import 'package:frankieuka/core/utils/utils.dart';
// import 'package:get/get.dart';

// class NewUpdateCertificateScreen extends StatelessWidget {
//   NewUpdateCertificateScreen({super.key});
//   final UpdateProfileController controller = Get.put(UpdateProfileController());

//   @override
//   Widget build(BuildContext context) {
//     final textTheme = Theme.of(context).textTheme;
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         surfaceTintColor: Colors.transparent,
//         elevation: 0,
//         leading: Utils.backButton(),
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 20.w),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 16.h.verticalSpace,
//                 // Title
//                 Text(
//                   'Upload Certificates or Portfolio',
//                   style: textTheme.titleLarge?.copyWith(
//                     fontWeight: FontWeight.w700,
//                     color: AppColors.surfaceColor,
//                     fontFamily: 'Black Sans',
//                   ),
//                 ),
//                 14.h.verticalSpace,

//                 // Description
//                 Text(
//                   'Showcase your expertise and achievements by uploading your professional certificates or portfolio samples. This helps clients trust your skills and choose you for the right jobs.',
//                   style: textTheme.bodyMedium?.copyWith(
//                     fontWeight: FontWeight.w400,
//                     color: Colors.black87,
//                     height: 1.4,
//                   ),
//                 ),
//                 40.h.verticalSpace,

//                 // Upload area
//                 Obx(
//                   () => controller.hasUploadedFiles
//                       ? _buildUploadedFilesList(controller)
//                       : _buildEmptyState(
//                           context: context,
//                           controller: controller,
//                         ),
//                 ),

//                 60.h.verticalSpace,
//                 // Continue button
//                 // Obx(
//                 //   () => Utils.primaryButton(
//                 //     context: context,
//                 //     title: controller.isUploading.value ? null : 'Continue',
//                 //     child: controller.isUploading.value
//                 //         ? const CircularProgressIndicator(color: Colors.white)
//                 //         : null,
//                 //     onTap: controller.isUploading.value
//                 //         ? null
//                 //         : () {
//                 //             controller.submitPortfolio();
//                 //           },
//                 //   ),
//                 // ),
//                 const SizedBox(height: 16),

//                 // Skip button
//                 Obx(
//                   () => Utils.primaryButton(
//                     context: context,
//                     title: 'Skip',
//                     backgroundColor: Colors.transparent,
//                     borderColor: AppColors.primaryColor,
//                     textColor: AppColors.primaryColor,
//                     onTap: controller.isUploading.value
//                         ? null
//                         : () {
//                             // Get.back();
//                           },
//                   ),
//                 ),
//                 const SizedBox(height: 40),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildEmptyState({
//     required BuildContext context,
//     required UpdateProfileController controller,
//   }) {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.symmetric(vertical: 24.h),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF7F8FA),
//         borderRadius: BorderRadius.circular(16.r),
//         border: Border.all(color: const Color(0xFF9E9E9E), width: 1.5.w),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           // Icon
//           Container(
//             width: 76.w,
//             height: 76.w,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               border: Border.all(color: AppColors.primaryColor, width: 2.5),
//             ),
//             child: Icon(
//               Icons.workspace_premium,
//               size: 40.sp,
//               color: AppColors.primaryColor,
//             ),
//           ),
//           24.h.verticalSpace,

//           // Text
//           Text(
//             'No Certificates or Portfolio\nadded',
//             textAlign: TextAlign.center,
//             style: Theme.of(context).textTheme.titleMedium?.copyWith(
//               fontWeight: FontWeight.w600,
//               color: const Color(0xFF1F3265),
//               fontSize: 18.sp,
//             ),
//           ),
//           12.h.verticalSpace,

//           Text(
//             'Upload your certificates (JPG)',
//             style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//               fontWeight: FontWeight.w400,
//               color: Colors.grey[600],
//               fontSize: 14.sp,
//             ),
//           ),
//           30.h.verticalSpace,

//           // Upload button
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 40.w),
//             child: Utils.primaryButton(
//               context: context,
//               title: 'Upload',
//               onTap: () {
//                 controller.showUploadOptions();
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildUploadedFilesList(UpdateProfileController controller) {
//     return Column(
//       children: [
//         ListView.builder(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           itemCount: controller.uploadedFiles.length,
//           itemBuilder: (context, index) {
//             final file = controller.uploadedFiles[index];
//             final fileName = file.path.split('/').last;

//             return Container(
//               margin: EdgeInsets.only(bottom: 12.h),
//               padding: EdgeInsets.all(8.r),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12.r),
//                 border: Border.all(color: AppColors.borderGrey, width: 1.w),
//               ),
//               child: Row(
//                 children: [
//                   // File preview or icon
//                   Container(
//                     width: 50.w,
//                     height: 50.w,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFF7F8FA),
//                       borderRadius: BorderRadius.circular(8.r),
//                       border: Border.all(
//                         color: AppColors.borderGrey,
//                         width: 1.w,
//                       ),
//                     ),
//                     child: fileName.toLowerCase().endsWith('.pdf')
//                         ? Icon(
//                             Icons.picture_as_pdf,
//                             color: AppColors.primaryColor,
//                             size: 24.sp,
//                           )
//                         : ClipRRect(
//                             borderRadius: BorderRadius.circular(8.r),
//                             child: Image.file(
//                               file,
//                               fit: BoxFit.cover,
//                               errorBuilder: (context, error, stackTrace) {
//                                 return Icon(
//                                   Icons.image,
//                                   color: AppColors.primaryColor,
//                                   size: 24.sp,
//                                 );
//                               },
//                             ),
//                           ),
//                   ),
//                   SizedBox(width: 12.w),

//                   // File name
//                   Expanded(
//                     child: Text(
//                       fileName,
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         color: Colors.black87,
//                         fontWeight: FontWeight.w500,
//                       ),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),

//                   // Remove button
//                   IconButton(
//                     onPressed: () => controller.removeFile(index),
//                     icon: Icon(
//                       Icons.close,
//                       color: Colors.grey[600],
//                       size: 20.sp,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//         SizedBox(height: 16.h),

//         // Add more button
//         SizedBox(
//           width: double.infinity,
//           height: 50.h,
//           child: OutlinedButton.icon(
//             onPressed: controller.showUploadOptions,
//             style: OutlinedButton.styleFrom(
//               side: BorderSide(color: AppColors.primaryColor, width: 2),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30.r),
//               ),
//             ),
//             icon: Icon(Icons.add, color: AppColors.primaryColor, size: 20.sp),
//             label: Text(
//               'Add More',
//               style: TextStyle(
//                 fontSize: 16.sp,
//                 fontWeight: FontWeight.w600,
//                 color: AppColors.primaryColor,
//               ),
//             ),
//           ),
//         ),
//         SizedBox(height: 24.h),
//       ],
//     );
//   }
// }
