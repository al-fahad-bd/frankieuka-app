import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/app/modules/client/artist_details/controllers/artist_details_controller.dart';
import 'package:get/get.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/utils/utils.dart';

class ServiceAtHomeSection extends StatelessWidget {
  ServiceAtHomeSection({super.key, required this.textTheme});

  final ArtistDetailsController controller =
      Get.find<ArtistDetailsController>();

  final TextStyle? textTheme;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeText = Theme.of(context).textTheme.bodyLarge;

    return Obx(() {
      final serviceType = controller.selectedServiceType.value;
      final isServiceAtHome = serviceType == 'home';
      final isVisit = serviceType == 'visit';

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Service Location',
            style: themeText?.copyWith(
              fontFamily: 'Urbanist',
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w700,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.all(16.r),
            width: double.infinity,
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceColor : Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    controller.updateServiceType('home');
                  },
                  child: Row(
                    spacing: 10.w,
                    children: [
                      Icon(
                        isServiceAtHome
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: isServiceAtHome
                            ? AppColors.primaryColor
                            : (isDark
                                  ? AppColors.white
                                  : const Color(0xFFDCE2E9)),
                        size: 22.r,
                      ),
                      Expanded(
                        child: Text(
                          'My Location (Client Address)',
                          style: themeText?.copyWith(
                            fontFamily: 'Urbanist',
                            color: isDark
                                ? AppColors.white
                                : const Color(0xFF001A51),
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (isServiceAtHome) ...[
                  SizedBox(height: 12.h),
                  Utils.customTextField(
                    context: context,
                    controller: controller.addressController,
                    hintText: 'Enter your address or postcode',
                    onChanged: (val) => controller.searchPostcodeAddresses(val),
                    borderColor: isDark
                        ? const Color(0xFF495882)
                        : const Color(0xFFDCE2E9),
                    radius: 10.r,
                    textColor: isDark ? Colors.white : const Color(0xFF001A51),
                    filledColor: isDark
                        ? const Color(0xFF354674)
                        : const Color(0xFFF0F2F5),
                    suffixIcon: Obx(() {
                      if (controller.isLocationLoading.value || controller.isPostcodeSearching.value) {
                        return Padding(
                          padding: EdgeInsets.all(12.r),
                          child: SizedBox(
                            width: 20.r,
                            height: 20.r,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        );
                      }
                      return IconButton(
                        icon: Icon(
                          Icons.gps_fixed,
                          color: AppColors.primaryColor,
                          size: 20.r,
                        ),
                        onPressed: () => controller.fetchCurrentLocation(),
                      );
                    }),
                  ),
                  Obx(() {
                    if (controller.postcodeSuggestions.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return Container(
                      margin: EdgeInsets.only(top: 8.h),
                      constraints: BoxConstraints(maxHeight: 180.h),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF354674) : Colors.white,
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          color: isDark ? const Color(0xFF495882) : const Color(0xFFDCE2E9),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: controller.postcodeSuggestions.length,
                        separatorBuilder: (_, __) => Divider(height: 1, color: isDark ? Colors.white12 : Colors.black12),
                        itemBuilder: (context, idx) {
                          final item = controller.postcodeSuggestions[idx];
                          return ListTile(
                            dense: true,
                            leading: Icon(Icons.location_on_outlined, size: 18.r, color: AppColors.primaryColor),
                            title: Text(
                              item,
                              style: themeText?.copyWith(
                                fontSize: 13.sp,
                                color: isDark ? Colors.white : const Color(0xFF001A51),
                              ),
                            ),
                            onTap: () => controller.selectPostcodeAddress(item),
                          );
                        },
                      ),
                    );
                  }),
                ],
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.all(16.r),
            width: double.infinity,
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceColor : Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
            ),
            child: GestureDetector(
              onTap: () {
                controller.updateServiceType('visit');
              },
              child: Row(
                spacing: 12.w,
                children: [
                  Icon(
                    isVisit
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    color: isVisit
                        ? AppColors.primaryColor
                        : (isDark ? AppColors.white : const Color(0xFFDCE2E9)),
                    size: 22.r,
                  ),
                  Expanded(
                    child: Text(
                      'Indoor Service Location (Stylist Address)',
                      style: themeText?.copyWith(
                        fontFamily: 'Urbanist',
                        color: isDark ? AppColors.white : const Color(0xFF001A51),
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    });
  }
}


/// same widget code: written by ChatGPT 👇

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// import '../../../../../../core/constants/app_colors.dart';
// import '../../../../../../core/utils/utils.dart';
// import 'package:lavishly/app/modules/client/artist_details/controllers/artist_details_controller.dart';
//
// class ServiceAtHomeSection extends StatelessWidget {
//   ServiceAtHomeSection({super.key, required this.textTheme});
//
//   final ArtistDetailsController controller = Get.find<ArtistDetailsController>();
//   final TextStyle? textTheme;
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Service at Home',
//             style: textTheme?.copyWith(
//               fontFamily: 'Black Sans',
//               fontWeight: FontWeight.w700,
//               color: AppColors.primaryColor,
//             ),
//           ),
//           SizedBox(height: 10.h),
//
//           /// --- SERVICE AT HOME OPTION ---
//           _ServiceOptionContainer(
//             isSelected: controller.selectedServiceType.value == 'home',
//             label: 'Service at Home',
//             textStyle: textTheme,
//             onTap: () => controller.updateServiceType('home'),
//             child: Utils.customTextField(
//               context: context,
//               hintText: 'Enter your address',
//               borderColor: const Color(0xFF495882),
//               radius: 4.r,
//               filledColor: const Color(0xFF354674),
//             ),
//           ),
//
//           SizedBox(height: 8.h),
//
//           /// --- VISIT OPTION ---
//           _ServiceOptionContainer(
//             isSelected: controller.selectedServiceType.value == 'visit',
//             label: 'Visit saloon/studio',
//             textStyle: textTheme,
//             onTap: () => controller.updateServiceType('visit'),
//           ),
//         ],
//       );
//     });
//   }
// }
//
// /// -------------------------------------------------------------------------
// /// REUSABLE SERVICE OPTION CONTAINER
// /// -------------------------------------------------------------------------
// class _ServiceOptionContainer extends StatelessWidget {
//   final bool isSelected;
//   final String label;
//   final TextStyle? textStyle;
//   final VoidCallback onTap;
//   final Widget? child;
//
//   const _ServiceOptionContainer({
//     required this.isSelected,
//     required this.label,
//     required this.textStyle,
//     required this.onTap,
//     this.child,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(10.r),
//       decoration: BoxDecoration(
//         color: AppColors.surfaceColor,
//         borderRadius: BorderRadius.circular(8.r),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           GestureDetector(
//             onTap: onTap,
//             behavior: HitTestBehavior.translucent,
//             child: Row(
//               children: [
//                 Icon(
//                   isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
//                   color: isSelected ? AppColors.primaryColor : AppColors.white,
//                 ),
//                 SizedBox(width: 8.w),
//                 Text(
//                   label,
//                   style: textStyle?.copyWith(
//                     fontFamily: 'Black Sans',
//                     fontWeight: FontWeight.w500,
//                     color: AppColors.white,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           if (child != null) child!,
//         ],
//       ),
//     );
//   }
// }

