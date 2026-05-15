import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/shared_widgets/custom_search_bar.dart';
import 'package:get/get.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/utils/utils.dart';
import '../../../../shared_widgets/artist_card_image_view.dart';
import '../../../../shared_widgets/artist_card_info.dart';
import '../controllers/category_controller.dart';
import '../../../../../app/routes/app_pages.dart'; 

class CategoryView extends GetView<CategoryController> {
  const CategoryView({super.key});
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundColor
          : AppColors.lightBackgroundColor,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.surfaceColor : Colors.white,
        elevation: 0,
        leading: Utils.backButton(
          iconColor: isDark ? Colors.white : const Color(0xFF001A51),
        ),
        title: Obx(
          () => Text(
            controller.categoryTitle.value,
            style: textTheme.bodyLarge?.copyWith(
              color: isDark ? Colors.white : const Color(0xFF001A51),
              fontWeight: FontWeight.w700,
              fontFamily: 'Urbanist',
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 20.h),
            color: isDark ? AppColors.surfaceColor : Colors.white,
            child: Row(
              spacing: 12.w,
              children: [
                Expanded(
                  child: CustomSearchBar(
                    onChanged: (value) => controller.updateSearchQuery(value),
                  ),
                ),
                // GestureDetector(
                //   onTap: () => Get.toNamed(Routes.FILTER),
                //   child: Container(
                //     padding: EdgeInsets.all(12.r),
                //     decoration: BoxDecoration(
                //       color: isDark
                //           ? const Color(0xFF323446).withAlpha(52)
                //           : const Color(0xFFF0F2F5),
                //       borderRadius: BorderRadius.circular(10.r),
                //       border: Border.all(
                //         color: isDark
                //             ? const Color(0xFF7B80AC)
                //             : const Color(0xFFDCE2E9),
                //       ),
                //     ),
                //     child: Image.asset(
                //       AppIcons.filter,
                //       width: 24.w,
                //       height: 24.h,
                //       color: isDark ? Colors.white : const Color(0xFF001A51),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Obx(() {
                if (controller.filteredProfessionals.isEmpty) {
                  return Center(
                    child: Text(
                      'No professionals found for ${controller.categoryTitle.value}',
                      style: textTheme.bodyLarge?.copyWith(
                        color: isDark ? Colors.white : const Color(0xFF717182),
                      ),
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: controller.filteredProfessionals.length,
                  padding: EdgeInsets.only(top: 10.h),
                  itemBuilder: (context, index) {
                    final item = controller.filteredProfessionals[index];
                    final user = item.user;
                    final name = user?.name ?? 'Unknown Artist';
                    final profileImage = user?.profileImage ?? '';
                    final specialization =
                        item.specialization?.join(', ') ?? 'No specialization';
                    final rating = (item.rating ?? 0).toDouble();
                    final currency = item.services?.isNotEmpty == true
                        ? item.services!.first.currency
                        : null;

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
                                imageUrl: profileImage,
                                isFavourite: controller
                                    .homeController
                                    .bookmarkedUserIds
                                    .contains(item.userId),
                                onTapFavourite: () => controller.homeController
                                    .toggleFavorite(item.userId ?? ''),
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
            ),
          ),
        ],
      ),
    );
  }
}
