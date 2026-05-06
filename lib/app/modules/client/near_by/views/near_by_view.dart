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
        // actions: [
        //   Utils.gradientCircularIcon(
        //     iconPath: AppIcons.notification,
        //     onTap: () {},
        //     iconColor: isDark ? Colors.white : const Color(0xFF001A51),
        //     gradientColors: isDark
        //         ? null
        //         : [const Color(0xFFF0F2F5), const Color(0xFFF0F2F5)],
        //   ),
        //   SizedBox(width: 8.w),
        // ],
      ),
      body: Column(
        children: [
          // AppBar(
          //   toolbarHeight: 70.h,
          //   backgroundColor: isDark ? AppColors.surfaceColor : Colors.white,
          //   title: CustomSearchBar(
          //     controller: controller.searchController,
          //     onSubmitted: (query) => controller.searchLocation(query),
          //   ),
          // ),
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
      // body: Stack(
      //   children: [
      //     // Map
      //  GoogleMap(
      //         initialCameraPosition: CameraPosition(
      //           target: controller.initialPosition,
      //           zoom: 12,
      //         ),
      //         markers: controller.markers,
      //         onMapCreated: controller.onMapCreated,
      //         myLocationButtonEnabled: true,
      //         myLocationEnabled: true,
      //         zoomControlsEnabled: false,
      //         mapToolbarEnabled: false,
      //       ),
      //
      //     // Artist Cards Slider at Bottom
      //     Positioned(
      //       left: 0,
      //       right: 0,
      //       bottom: 0,
      //       child: _buildArtistSlider(),
      //     ),
      //   ],
      // ),
    );
  }

  // Widget _buildArtistSlider() {
  //   return Obx(() {
  //     final artistsList = controller.artists;
  //     final selected = controller.selectedArtistIndex.value;
  //
  //     return Container(
  //       height: 180,
  //       decoration: BoxDecoration(
  //         gradient: LinearGradient(
  //           begin: Alignment.topCenter,
  //           end: Alignment.bottomCenter,
  //           colors: [
  //             Colors.transparent,
  //             Colors.black.withOpacity(0.1),
  //           ],
  //         ),
  //       ),
  //       child: ListView.builder(
  //         scrollDirection: Axis.horizontal,
  //         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
  //         itemCount: artistsList.length,
  //         itemBuilder: (context, index) {
  //           final artist = artistsList[index];
  //           final isSelected = selected == index;
  //
  //           return GestureDetector(
  //             onTap: () => controller.onArtistCardTapped(index),
  //             child: AnimatedContainer(
  //               duration: const Duration(milliseconds: 300),
  //               width: 280,
  //               margin: const EdgeInsets.only(right: 16),
  //               decoration: BoxDecoration(
  //                 color: Colors.white,
  //                 borderRadius: BorderRadius.circular(16),
  //                 boxShadow: [
  //                   BoxShadow(
  //                     color: Colors.black.withOpacity(0.15),
  //                     blurRadius: isSelected ? 20 : 10,
  //                     offset: Offset(0, isSelected ? 8 : 4),
  //                   ),
  //                 ],
  //                 border: isSelected
  //                     ? Border.all(color: Colors.blue, width: 2)
  //                     : null,
  //               ),
  //               child: Padding(
  //                 padding: const EdgeInsets.all(16),
  //                 child: Row(
  //                   children: [
  //                     // Artist Image
  //                     Container(
  //                       width: 80,
  //                       height: 80,
  //                       decoration: BoxDecoration(
  //                         borderRadius: BorderRadius.circular(12),
  //                         color: Colors.grey[200],
  //                         image: artist.imageUrl != null
  //                             ? DecorationImage(
  //                           image: NetworkImage(artist.imageUrl!),
  //                           fit: BoxFit.cover,
  //                         )
  //                             : null,
  //                       ),
  //                       child: artist.imageUrl == null
  //                           ? Icon(
  //                         Icons.person,
  //                         size: 40,
  //                         color: Colors.grey[400],
  //                       )
  //                           : null,
  //                     ),
  //                     const SizedBox(width: 16),
  //
  //                     // Artist Info
  //                     Expanded(
  //                       child: Column(
  //                         crossAxisAlignment: CrossAxisAlignment.start,
  //                         mainAxisAlignment: MainAxisAlignment.center,
  //                         children: [
  //                           Text(
  //                             artist.name,
  //                             style: const TextStyle(
  //                               fontSize: 18,
  //                               fontWeight: FontWeight.bold,
  //                               color: Colors.black87,
  //                             ),
  //                             maxLines: 1,
  //                             overflow: TextOverflow.ellipsis,
  //                           ),
  //                           const SizedBox(height: 8),
  //                           Row(
  //                             children: [
  //                               Icon(
  //                                 Icons.location_on,
  //                                 size: 16,
  //                                 color: Colors.grey[600],
  //                               ),
  //                               const SizedBox(width: 4),
  //                               Expanded(
  //                                 child: Text(
  //                                   artist.location,
  //                                   style: TextStyle(
  //                                     fontSize: 14,
  //                                     color: Colors.grey[600],
  //                                   ),
  //                                   maxLines: 2,
  //                                   overflow: TextOverflow.ellipsis,
  //                                 ),
  //                               ),
  //                             ],
  //                           ),
  //                           const SizedBox(height: 8),
  //                           Container(
  //                             padding: const EdgeInsets.symmetric(
  //                               horizontal: 12,
  //                               vertical: 6,
  //                             ),
  //                             decoration: BoxDecoration(
  //                               color: Colors.blue.withOpacity(0.1),
  //                               borderRadius: BorderRadius.circular(20),
  //                             ),
  //                             child: const Text(
  //                               'View Profile',
  //                               style: TextStyle(
  //                                 fontSize: 12,
  //                                 color: Colors.blue,
  //                                 fontWeight: FontWeight.w600,
  //                               ),
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             ),
  //           );
  //         },
  //       ),
  //     );
  //   });
  // }
}

class _UserPin extends StatelessWidget {
  const _UserPin();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Transform.translate(
        offset: const Offset(0, -15), // optional adjustment if needed
        child: Icon(Icons.my_location, color: Colors.blue, size: 30.r),
      ),
    );
  }
}
