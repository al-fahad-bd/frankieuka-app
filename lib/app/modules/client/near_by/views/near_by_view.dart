import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/app/modules/client/artist_details/views/widgets/map_section.dart';
import 'package:lavishly/app/routes/app_pages.dart';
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

                  int profIndex = 0;
                  for (var prof in controller.nearbyProfessionals) {
                    if (prof.user?.location?.latitude != null &&
                        prof.user?.location?.longitude != null) {
                      // Add a tiny offset to separate overlapping markers
                      final double offset = profIndex * 0.0005;
                      final pt = LatLng(
                        prof.user!.location!.latitude! + offset,
                        prof.user!.location!.longitude! + offset,
                      );
                      profIndex++;

                      log(
                        '📍 Professional Marker $profIndex: ${prof.user?.name} at ${pt.latitude}, ${pt.longitude}',
                      );

                      final isSelected =
                          controller.selectedProfessional.value?.id == prof.id;
                      final dist = (prof.distance ?? 0.0).toStringAsFixed(2);

                      if (isSelected) {
                        polylines.add(
                          Polyline(
                            points: [controller.userPosition.value, pt],
                            color: AppColors.primaryColor,
                            strokeWidth: 3.0,
                          ),
                        );
                      }

                      markers.add(
                        Marker(
                          point: pt,
                          width: 120.w,
                          height: 80.h,
                          alignment: Alignment.bottomCenter,
                          child: GestureDetector(
                            onTap: () {
                              controller.selectedProfessional.value = prof;
                            },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Distance Badge
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 6.w,
                                    vertical: 2.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFCCA76A),
                                    borderRadius: BorderRadius.circular(10.r),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.2,
                                        ),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    '${(prof.user?.name != null && prof.user!.name!.isNotEmpty) ? prof.user!.name! : (prof.user?.location?.address ?? '')} ($dist km)',
                                    style: TextStyle(
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                // Pin Icon
                                Icon(
                                  Icons.location_on,
                                  color: Colors.red,
                                  size: 36.r,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.3,
                                      ),
                                      offset: const Offset(0, 2),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                  }

                  log(
                    '🎨 NearbyView: Rendering ${markers.length - 1} professionals and 1 user pin',
                  );

                  return MapSection(
                    initialCenter: controller.userPosition.value,
                    markers: markers,
                    polylines: polylines,
                    mapController: controller.mapController,
                    height: double.infinity,
                  );
                }),
                Positioned(
                  bottom: 120.h,
                  right: 20.w,
                  child: GestureDetector(
                    onTap: () => controller.moveToCurrentLocation(),
                    child: Container(
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.surfaceColor : Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Obx(() {
                        if (controller.isFetchingNearby.value) {
                          return SizedBox(
                            width: 24.r,
                            height: 24.r,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.r,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Color(0xFFCCA76A),
                              ),
                            ),
                          );
                        }
                        return Icon(
                          Icons.my_location,
                          color: const Color(0xFFCCA76A),
                          size: 24.r,
                        );
                      }),
                    ),
                  ),
                ),
                // Selected Professional Card
                Obx(() {
                  final prof = controller.selectedProfessional.value;
                  if (prof == null) return const SizedBox.shrink();

                  return Positioned(
                    bottom: 20.h,
                    left: 20.w,
                    right: 20.w,
                    child: GestureDetector(
                      onTap: () {
                        if (prof.id != null) {
                          Get.toNamed(
                            Routes.ARTIST_DETAILS,
                            arguments: {'professionalId': prof.id},
                          );
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.all(12.r),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.surfaceColor : Colors.white,
                          borderRadius: BorderRadius.circular(16.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.15),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            // Profile Image
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12.r),
                              child: prof.user?.profileImage != null
                                  ? Image.network(
                                      prof.user!.profileImage!,
                                      width: 80.w,
                                      height: 80.h,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => Image.asset(
                                        'assets/images/makeup_artist.png', // Fallback
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : Container(
                                      width: 80.w,
                                      height: 80.h,
                                      color: Colors.grey[300],
                                      child: Icon(
                                        Icons.person,
                                        size: 40.r,
                                        color: Colors.grey[500],
                                      ),
                                    ),
                            ),
                            SizedBox(width: 12.w),
                            // Professional Info
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          prof.user?.name ?? 'Unknown Artist',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleSmall
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: isDark
                                                    ? Colors.white
                                                    : const Color(0xFF001A51),
                                              ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () =>
                                            controller
                                                    .selectedProfessional
                                                    .value =
                                                null,
                                        child: Icon(
                                          Icons.close,
                                          size: 20.r,
                                          color: Colors.grey[500],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    prof.specialization?.join(', ') ??
                                        'No specialization',
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: isDark
                                          ? Colors.grey[400]
                                          : Colors.grey[600],
                                      fontFamily: 'Urbanist',
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 8.h),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.star_rounded,
                                        color: Colors.amber,
                                        size: 18.r,
                                      ),
                                      SizedBox(width: 4.w),
                                      Text(
                                        prof.rating?.toStringAsFixed(1) ??
                                            '0.0',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13.sp,
                                          color: isDark
                                              ? Colors.white
                                              : const Color(0xFF001A51),
                                        ),
                                      ),
                                      const Spacer(),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8.w,
                                          vertical: 2.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0x1A00B2AE),
                                          borderRadius: BorderRadius.circular(
                                            6.r,
                                          ),
                                        ),
                                        child: Text(
                                          '${prof.distance?.toStringAsFixed(1)} km',
                                          style: TextStyle(
                                            color: const Color(0xFF00B2AE),
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12.sp,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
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
