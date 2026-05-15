import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/routes/app_pages.dart';
import 'package:frankieuka/app/shared_widgets/artist_card_image_view.dart';
import 'package:frankieuka/app/shared_widgets/artist_card_info.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:get/get.dart';

import '../controllers/see_all_views_controller.dart';

class SeeAllViewsView extends GetView<SeeAllViewsController> {
  const SeeAllViewsView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundColor
          : const Color(0xFFF7F8FA),
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: isDark ? AppColors.surfaceColor : Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            margin: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey[100],
            ),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 18.r,
              color: isDark ? Colors.white : const Color(0xFF001A51),
            ),
          ),
        ),
        title: Text(
          'All Artists',
          style: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: isDark ? Colors.white : const Color(0xFF001A51),
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // ── Search bar ──────────────────────────────────────────────
          Container(
            color: isDark ? AppColors.surfaceColor : Colors.white,
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
            child: Container(
              height: 50.h,
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withOpacity(0.08)
                    : const Color(0xFFF2F3F5),
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: TextField(
                controller: controller.searchController,
                style: textTheme.bodyMedium?.copyWith(
                  color: isDark ? Colors.white : const Color(0xFF001A51),
                ),
                decoration: InputDecoration(
                  hintText: 'Search by name or profession…',
                  hintStyle: textTheme.bodyMedium?.copyWith(
                    color: isDark
                        ? Colors.white.withOpacity(0.4)
                        : const Color(0xFF9597A1),
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: isDark
                        ? Colors.white.withOpacity(0.5)
                        : const Color(0xFF9597A1),
                    size: 22.r,
                  ),
                  suffixIcon: Obx(() {
                    if (controller.searchQuery.value.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return GestureDetector(
                      onTap: () {
                        controller.searchController.clear();
                      },
                      child: Icon(
                        Icons.close_rounded,
                        size: 20.r,
                        color: isDark
                            ? Colors.white.withOpacity(0.5)
                            : const Color(0xFF9597A1),
                      ),
                    );
                  }),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 14.h,
                    horizontal: 4.w,
                  ),
                ),
              ),
            ),
          ),

          // ── Results count ─────────────────────────────────────────
          Obx(() {
            final count = controller.filteredArtists.length;
            final query = controller.searchQuery.value.trim();
            return Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              child: Text(
                query.isEmpty
                    ? '$count artists available'
                    : '$count result${count != 1 ? 's' : ''} for "$query"',
                style: textTheme.bodySmall?.copyWith(
                  color: isDark
                      ? Colors.white.withOpacity(0.5)
                      : const Color(0xFF9597A1),
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }),

          // ── List ──────────────────────────────────────────────────
          Expanded(
            child: Obx(() {
              final list = controller.filteredArtists;

              if (list.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: 64.r,
                        color: isDark
                            ? Colors.white.withOpacity(0.2)
                            : Colors.grey[300],
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'No artists found',
                        style: textTheme.bodyLarge?.copyWith(
                          color: isDark
                              ? Colors.white.withOpacity(0.5)
                              : AppColors.paragraphColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        'Try a different name or profession',
                        style: textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? Colors.white.withOpacity(0.35)
                              : const Color(0xFF9597A1),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final item = list[index];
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
                      margin: EdgeInsets.only(bottom: 16.h),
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(
                            () => ArtistCardImageView(
                              gradientColor2: Colors.transparent,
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
        ],
      ),
    );
  }
}
