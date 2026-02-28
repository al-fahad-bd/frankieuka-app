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

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/utils/utils.dart';
import '../controllers/artist_details_controller.dart';

class ArtistDetailsView extends GetView<ArtistDetailsController> {
  const ArtistDetailsView({super.key});

  Widget tabView(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return ServiceDetails(controller: controller);
      case 1:
        return  MapSection();
      case 2:
        return Portfolios();
      case 3:
        return ReviewSection();
      case 4:
        return ArtistAbout();
      case 5:
        return BookingForm();

      default:
        return SizedBox.shrink(); // or any fallback widget
    }
  }
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundColor : AppColors.lightBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Obx(() {
              final prof = controller.professional.value;

              return ArtistCardImageView(
                height: 230.h,
                imageUrl: prof?.profileImage,
                backButton: Utils.gradientCircularIcon(
                  icon: Icons.arrow_back_rounded,
                  themeContext: context,
                  onTap: () {
                    Get.back();
                  },
                ),
                onTapFavourite: () {},
                infoWidget: prof != null
                    ? ArtistCardInfo(
                        name: prof.name,
                        profession: prof.getFormattedSpecialization(),
                        rating: prof.rating,
                        // distance: 'N/A',  // Can be calculated if needed
                        // price: 'From \$400',  // Can be from services
                      )
                    : ArtistCardInfo(), // Fallback to default
              );
            }),
            SizedBox(
              height: 18.h,
            ),
            Column(
              children: [
                // controller.selectedTabIndex.value > controller.tabs.length ?  ArtistDetailsTapBar() : SizedBox.shrink(),
                ArtistDetailsTapBar(),
                SizedBox(
                  height: 26.h,
                ),
                Obx(
                  () => tabView(controller.selectedTabIndex.value),
                ), // ServiceDetails(controller: controller),
                SizedBox(
                  height: 24.h,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}









