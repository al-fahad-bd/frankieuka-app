import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/home/controllers/home_controller.dart';
import 'package:frankieuka/app/routes/app_pages.dart';
import 'package:get/get.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../shared_widgets/artist_card_image_view.dart';
import '../../../../../shared_widgets/artist_card_info.dart';

class ArtistSection extends StatelessWidget {
  const ArtistSection({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final controller = Get.find<HomeController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        Row(
          children: [
            Text(
              'All Artist',
              style: textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: isDark ? AppColors.white : const Color(0xFF001A51),
              ),
            ),
            Spacer(),
            GestureDetector(
              onTap: () {
                Get.toNamed(Routes.SEE_ALL_VIEWS);
              },
              child: Text(
                'View all',
                style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 24.h),

        // Show loading, error, or list
        Obx(() {
          // Loading state
          if (controller.isLoadingProfessionals.value) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(40.h),
                child: CircularProgressIndicator(color: AppColors.primaryColor),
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
          if (controller.clientServices.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(40.h),
                child: Text(
                  'No artists found',
                  style: textTheme.bodyLarge?.copyWith(
                    color: isDark ? Colors.white : AppColors.paragraphColor,
                  ),
                ),
              ),
            );
          }

          // List of artists from services API — show max 6 on home
          final displayList = controller.clientServices.take(6).toList();
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displayList.length,
            itemBuilder: (context, index) {
              final item = displayList[index];
              final user = item.user;
              final name = user?.name ?? 'Unknown Artist';
              final profileImage = user?.profileImage ?? '';
              final specialization =
                  item.specialization?.join(', ') ?? 'No specialization';
              final rating = (item.rating ?? 0).toDouble();
              final currency = item.services?.isNotEmpty == true ? item.services!.first.currency : null;

              return GestureDetector(
                onTap: () {
                  if (item.id != null) {
                    Get.toNamed(
                      Routes.ARTIST_DETAILS,
                      arguments: {'professionalId': item.id},
                    );
                  }
                },
                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: 20.h),
                  padding: EdgeInsets.zero,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.surfaceColor : Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    boxShadow: isDark
                        ? null
                        : [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(
                        () => ArtistCardImageView(
                          gradientColor2: Colors.transparent,
                          imageUrl: profileImage,
                          isFavourite: controller.bookmarkedUserIds.contains(
                            item.userId,
                          ),
                          onTapFavourite: () =>
                              controller.toggleFavorite(item.userId ?? ''),
                        ),
                      ),
                      ArtistCardInfo(
                        name: name,
                        profession: specialization,
                        rating: rating,
                        price: item.totalPrice.toString(),
                        currency: currency,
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
