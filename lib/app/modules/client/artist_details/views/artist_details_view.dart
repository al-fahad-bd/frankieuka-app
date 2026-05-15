import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/artist_about.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/artist_details_tap_bar.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/booking_form.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/map_section.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/portfolios.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/review_section.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/service_details.dart';
import 'package:frankieuka/app/shared_widgets/artist_card_image_view.dart';
import 'package:frankieuka/app/shared_widgets/artist_card_info.dart';

import 'package:get/get.dart';

import 'package:frankieuka/app/modules/client/home/controllers/home_controller.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/utils/utils.dart';
import 'package:latlong2/latlong.dart';
import '../controllers/artist_details_controller.dart';

class ArtistDetailsView extends GetView<ArtistDetailsController> {
  const ArtistDetailsView({super.key});

  Widget tabView(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return ServiceDetails(controller: controller);
      case 1:
        final location = controller.professional.value?.user?.location;
        final lat = location?.latitude;
        final lng = location?.longitude;
        return MapSection(
          key: ValueKey('${lat}_$lng'),
          initialCenter: lat != null && lng != null ? LatLng(lat, lng) : null,
          label: location?.address,
        );
      case 2:
        return Portfolios(controller: controller);
      case 3:
        return ReviewSection(controller: controller);
      case 4:
        return ArtistAbout(controller: controller);
      case 5:
        return const BookingForm();
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundColor
          : AppColors.lightBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Obx(() {
              final homeController = Get.find<HomeController>();
              final userId = controller.professional.value?.userId;
              return ArtistCardImageView(
                height: 230.h,
                imageUrl: controller.artistProfileImage,
                backButton: Utils.gradientCircularIcon(
                  icon: Icons.arrow_back_rounded,
                  themeContext: context,
                  onTap: () => Get.back(),
                ),
                isFavourite:
                    userId != null &&
                    homeController.bookmarkedUserIds.contains(userId),
                onTapFavourite: () {
                  if (userId != null) {
                    homeController.toggleFavorite(userId);
                  }
                },
                infoWidget: ArtistCardInfo(
                  name: controller.artistName,
                  profession: controller.formattedSpecialization,
                  rating: controller.artistRating,
                  price: controller.totalArtistPrice,
                  currency: controller.artistCurrency,
                ),
              );
            }),
            SizedBox(height: 18.h),
            Column(
              children: [
                ArtistDetailsTapBar(),
                SizedBox(height: 26.h),
                Obx(() => tabView(controller.selectedTabIndex.value)),
                SizedBox(height: 24.h),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
