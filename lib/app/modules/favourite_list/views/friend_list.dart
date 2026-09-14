import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/app/modules/favourite_list/controller/favourite_controller.dart';
import 'package:lavishly/app/shared_widgets/user_card.dart';
import 'package:lavishly/core/constants/app_colors.dart';
import 'package:get/get.dart';
import 'package:lavishly/app/routes/app_pages.dart';

class FriendList extends StatelessWidget {
  FriendList({super.key});
  final FavouriteController controller = Get.put(FavouriteController());

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundColor
          : AppColors.lightBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDark ? Colors.white : const Color(0xFF001F54),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Favorite List',
          style: TextStyle(
            color: isDark ? Colors.white : const Color(0xFF001F54),
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.homeController.favoriteProfessionals.isEmpty) {
          return Center(
            child: Text(
              'No favorites yet',
              style: TextStyle(
                color: isDark ? Colors.white70 : Colors.black54,
                fontSize: 16.sp,
              ),
            ),
          );
        }

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: ListView.builder(
            itemCount: controller.homeController.favoriteProfessionals.length,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              final item =
                  controller.homeController.favoriteProfessionals[index];
              final user = item.user;
              final name = user?.name ?? 'Unknown Artist';
              final avatarUrl = user?.profileImage ?? '';
              final profession =
                  item.specialization?.join(', ') ?? 'No specialization';
              final rating = (item.rating ?? 0).toDouble();

              return UserCard(
                name: name,
                avatarUrl: avatarUrl,
                profession: profession,
                rating: rating,
                isVerified:
                    (item.verification == 'APPROVED') && (item.media?.isNotEmpty ?? false),
                onTap: () {
                  final profId = item.id ?? item.userId;
                  if (profId != null) {
                    Get.toNamed(
                      Routes.ARTIST_DETAILS,
                      arguments: {'professionalId': profId},
                    );
                  }
                },
                onLikePressed: () {
                  if (item.userId != null) {
                    controller.homeController.toggleFavorite(item.userId!);
                  }
                },
              );
            },
          ),
        );
      }),
    );
  }
}
