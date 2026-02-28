import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/home/controllers/home_controller.dart';
import 'package:frankieuka/app/routes/app_pages.dart';
import 'package:get/get.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../shared_widgets/artist_card_image_view.dart';
import '../../../../../shared_widgets/artist_card_info.dart';


class ArtistSection extends StatelessWidget {
  const ArtistSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final controller = Get.find<HomeController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        Row(
          children: [
            Text('All Artist',style: textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: isDark ? AppColors.white : const Color(0xFF001A51),
            ) ,),
            Spacer(),
            GestureDetector(
              onTap: (){},
              child: Text('View all',style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryColor
              ) ,),
            ),
          ],
        ),
        SizedBox(height: 24.h,),

        // Show loading, error, or list
        Obx(() {
          // Loading state
          if (controller.isLoadingProfessionals.value) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(40.h),
                child: CircularProgressIndicator(
                  color: AppColors.primaryColor,
                ),
              ),
            );
          }

          // Error state
          if (controller.errorMessage.value.isNotEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(20.h),
                child: Column(
                  children: [
                    Text(
                      controller.errorMessage.value,
                      style: textTheme.bodyLarge?.copyWith(
                        color: AppColors.appRed,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 16.h),
                    ElevatedButton(
                      onPressed: controller.refreshProfessionals,
                      child: Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          // Empty state
          if (controller.professionals.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(40.h),
                child: Text(
                  'No professionals found',
                  style: textTheme.bodyLarge?.copyWith(
                    color: isDark ? Colors.white : AppColors.paragraphColor,
                  ),
                ),
              ),
            );
          }

          // List of professionals
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.professionals.length,
            itemBuilder: (context, index) {
              final professional = controller.professionals[index];

              // No need to filter - verified API returns only complete profiles
              
              return GestureDetector(
                onTap: () {
                  // Navigate with professional profile ID
                  Get.toNamed(
                    Routes.ARTIST_DETAILS,
                    arguments: {'professionalId': professional.id},
                  );
                },
                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: 20.h),
                  padding: EdgeInsets.zero,
                  decoration: BoxDecoration(
                      color: isDark ? AppColors.surfaceColor : Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: isDark ? null : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        )
                      ]
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ArtistCardImageView(
                        gradientColor2: Colors.transparent,
                        imageUrl: professional.profileImage,
                      ),
                      ArtistCardInfo(
                        name: professional.name,
                        profession: professional.getFormattedSpecialization(),
                        rating: professional.rating,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }),
      ],
    );
  }
}



