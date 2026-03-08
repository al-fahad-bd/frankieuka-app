import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/artist_details/controllers/artist_details_controller.dart';
import 'package:frankieuka/core/constants/app_images.dart';
import 'package:get/get.dart';

class Portfolios extends StatelessWidget {
  const Portfolios({super.key, required this.controller});

  final ArtistDetailsController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final media = controller.mediaList;

      if (media.isEmpty) {
        return Padding(
          padding: EdgeInsets.all(40.r),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.photo_library_outlined,
                  size: 48.r,
                  color: Colors.grey[400],
                ),
                SizedBox(height: 12.h),
                Text(
                  'No portfolio photos yet',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.grey[500],
                    fontFamily: 'Urbanist',
                  ),
                ),
              ],
            ),
          ),
        );
      }

      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: media.length,
        padding: EdgeInsets.all(16.r),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.h,
          mainAxisSpacing: 16.w,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          final url = media[index].mediaUrl ?? '';
          return ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: url.isNotEmpty
                ? Image.network(
                    url,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Image.asset(AppImages.makeupArtist, fit: BoxFit.cover),
                  )
                : Image.asset(AppImages.makeupArtist, fit: BoxFit.cover),
          );
        },
      );
    });
  }
}
