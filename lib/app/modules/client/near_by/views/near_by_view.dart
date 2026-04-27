import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/artist_details/views/widgets/map_section.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_icons.dart';
import '../controllers/near_by_controller.dart';

class NearByView extends GetView<NearByController> {
  const NearByView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70.h,
        backgroundColor: isDark ? AppColors.surfaceColor : Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your location',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w400,
                color: isDark
                    ? AppColors.inputTextColor
                    : const Color(0xFF717182),
              ),
            ),
            SizedBox(height: 6.h),
            Obx(() {
              return Row(
                spacing: 6.w,
                children: [
                  Image.asset(
                    AppIcons.locationFilled,
                    width: 20.w,
                    height: 20.h,
                    color: const Color(0xFFCCA76A),
                  ),
                  Expanded(
                    child: Text(
                      controller.homeController.currentLocation.value,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : const Color(0xFF001A51),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Obx(() {
                  List<Marker> markers = [
                    Marker(
                      point: controller.userPosition.value,
                      width: 36,
                      height: 36,
                      child: const _UserPin(),
                    ),
                  ];

                  List<Polyline> polylines = [];

                  for (var prof in controller.nearbyProfessionals) {
                    if (prof.user?.location?.latitude != null &&
                        prof.user?.location?.longitude != null) {
                      final pt = LatLng(
                        prof.user!.location!.latitude!,
                        prof.user!.location!.longitude!,
                      );

                      final isSelected =
                          controller.selectedProfessional.value?.id == prof.id;
                      final dist = (prof.distance ?? 0.0).toStringAsFixed(2);

                      if (isSelected) {
                        polylines.add(
                          Polyline(
                            points: [controller.userPosition.value, pt],
                            color: Colors.yellow,
                            strokeWidth: 4.0,
                          ),
                        );
                      }

                      markers.add(
                        Marker(
                          point: pt,
                          width: 80,
                          height: 60,
                          child: GestureDetector(
                            onTap: () {
                              controller.selectedProfessional.value = prof;
                            },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (isSelected)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 4.w,
                                      vertical: 2.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? const Color(0xFF333333)
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(4.r),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.1),
                                          blurRadius: 4,
                                        ),
                                      ],
                                    ),
                                    child: Text(
                                      '$dist km',
                                      style: TextStyle(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.bold,
                                        color: isDark
                                            ? Colors.white
                                            : Colors.black87,
                                      ),
                                    ),
                                  ),
                                Icon(
                                  Icons.location_on,
                                  color: isSelected
                                      ? Colors.yellow
                                      : Colors.red,
                                  size: 30,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                  }

                  return MapSection(
                    initialCenter: controller.userPosition.value,
                    markers: markers,
                    polylines: polylines,
                  );
                }),
                Positioned(
                  bottom: 20.h,
                  right: 30.w,
                  child: GestureDetector(
                    onTap: () => controller.moveToCurrentLocation(),
                    child: Container(
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.surfaceColor : Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.my_location,
                        color: const Color(0xFFCCA76A),
                        size: 24.r,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UserPin extends StatelessWidget {
  const _UserPin();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Transform.translate(
        offset: const Offset(0, -15),
        child: Icon(Icons.my_location, color: Colors.blue, size: 30.r),
      ),
    );
  }
}
