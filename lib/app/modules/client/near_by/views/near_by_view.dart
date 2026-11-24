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
import '../model/nearby_professional_model.dart';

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
              final address = controller.currentAddress.value.isNotEmpty
                  ? controller.currentAddress.value
                  : controller.homeController.currentLocation.value;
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
                      address,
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
                          width: 130.w,
                          height: 85.h,
                          alignment: Alignment.bottomCenter,
                          child: GestureDetector(
                            onTap: () {
                              controller.selectProfessional(prof);
                            },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Distance Badge
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isSelected ? 8.w : 6.w,
                                    vertical: isSelected ? 3.h : 2.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? const Color(0xFFCCA76A)
                                        : (isDark
                                              ? AppColors.surfaceColor
                                              : const Color(0xFF1E293B)),
                                    borderRadius: BorderRadius.circular(10.r),
                                    border: isSelected
                                        ? Border.all(
                                            color: Colors.white,
                                            width: 1.5,
                                          )
                                        : null,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: isSelected ? 0.35 : 0.2,
                                        ),
                                        blurRadius: isSelected ? 6 : 4,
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
                                  color: isSelected
                                      ? const Color(0xFFCCA76A)
                                      : Colors.red,
                                  size: isSelected ? 40.r : 34.r,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withValues(
                                        alpha: isSelected ? 0.35 : 0.25,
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
                    onMapReady: controller.onMapReady,
                    height: double.infinity,
                    onTap: (tapPosition, point) {
                      controller.onMapTapped(point);
                    },
                  );
                }),
                // Top Search Bar and Suggestions List
                Positioned(
                  top: 16.h,
                  left: 16.w,
                  right: 16.w,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildSearchBar(context, isDark),
                      _buildSuggestionsList(context, isDark),
                    ],
                  ),
                ),
                // Status Indicator when fetching services
                Positioned(
                  top: 72.h,
                  left: 20.w,
                  right: 20.w,
                  child: Obx(() {
                    if (!controller.isFetchingNearby.value) {
                      return const SizedBox.shrink();
                    }
                    return Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.surfaceColor.withValues(alpha: 0.95)
                              : Colors.white.withValues(alpha: 0.95),
                          borderRadius: BorderRadius.circular(20.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.15),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 14.r,
                              height: 14.r,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Color(0xFFCCA76A),
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'Searching services nearby...',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFF001A51),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                // Adaptive GPS Button positioned cleanly above bottom carousel
                Obx(() {
                  final isCardVisible =
                      controller.selectedProfessional.value != null &&
                      controller.nearbyProfessionals.isNotEmpty;
                  return Positioned(
                    bottom: isCardVisible ? 215.h : 85.h,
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
                        child: controller.isFetchingNearby.value
                            ? SizedBox(
                                width: 24.r,
                                height: 24.r,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.r,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        Color(0xFFCCA76A),
                                      ),
                                ),
                              )
                            : Icon(
                                Icons.my_location,
                                color: const Color(0xFFCCA76A),
                                size: 24.r,
                              ),
                      ),
                    ),
                  );
                }),
                // Horizontal Swipeable Professional Cards Carousel or Status Notice
                Positioned(
                  bottom: 16.h,
                  left: 0,
                  right: 0,
                  child: Obx(() {
                    if (controller.isFetchingNearby.value) {
                      return const SizedBox.shrink();
                    }

                    if (controller.nearbyProfessionals.isEmpty) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 14.h,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.surfaceColor
                                : Colors.white,
                            borderRadius: BorderRadius.circular(16.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.12),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                            border: Border.all(
                              color: isDark
                                  ? Colors.white12
                                  : const Color(0xFFE5E7EB),
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(10.r),
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFFCCA76A,
                                  ).withValues(alpha: 0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.person_search_outlined,
                                  color: const Color(0xFFCCA76A),
                                  size: 24.r,
                                ),
                              ),
                              SizedBox(width: 14.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'No services in this area',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14.sp,
                                        color: isDark
                                            ? Colors.white
                                            : const Color(0xFF001A51),
                                        fontFamily: 'Urbanist',
                                      ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      'No Stylists found with location coordinates. Search or tap another area on the map.',
                                      style: TextStyle(
                                        fontSize: 11.sp,
                                        color: isDark
                                            ? Colors.grey[400]
                                            : Colors.grey[600],
                                        fontFamily: 'Urbanist',
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    final selectedProf = controller.selectedProfessional.value;
                    if (selectedProf == null) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 12.h,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.surfaceColor
                                : Colors.white,
                            borderRadius: BorderRadius.circular(16.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.12),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                            border: Border.all(
                              color: isDark
                                  ? Colors.white12
                                  : const Color(0xFFE5E7EB),
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(8.r),
                                decoration: const BoxDecoration(
                                  color: Color(0x1A00B2AE),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.near_me_rounded,
                                  color: const Color(0xFF00B2AE),
                                  size: 20.r,
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Text(
                                  '${controller.nearbyProfessionals.length} professional${controller.nearbyProfessionals.length > 1 ? 's' : ''} available nearby',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.sp,
                                    color: isDark
                                        ? Colors.white
                                        : const Color(0xFF001A51),
                                    fontFamily: 'Urbanist',
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  controller.selectProfessional(
                                    controller.nearbyProfessionals.first,
                                  );
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10.w,
                                    vertical: 4.h,
                                  ),
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  'View',
                                  style: TextStyle(
                                    color: const Color(0xFFCCA76A),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13.sp,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    // Swipeable PageView for professionals
                    return SizedBox(
                      height: 195.h,
                      child: PageView.builder(
                        controller: controller.pageController,
                        itemCount: controller.nearbyProfessionals.length,
                        physics: const BouncingScrollPhysics(),
                        onPageChanged: (index) {
                          if (index >= 0 &&
                              index < controller.nearbyProfessionals.length) {
                            controller.selectProfessional(
                              controller.nearbyProfessionals[index],
                              animatePage: false,
                            );
                          }
                        },
                        itemBuilder: (context, index) {
                          final prof = controller.nearbyProfessionals[index];
                          final isSelected = selectedProf.id == prof.id;
                          return _buildProfessionalCard(
                            context: context,
                            prof: prof,
                            index: index,
                            total: controller.nearbyProfessionals.length,
                            isSelected: isSelected,
                            isDark: isDark,
                          );
                        },
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfessionalCard({
    required BuildContext context,
    required NearbyProfessionalData prof,
    required int index,
    required int total,
    required bool isSelected,
    required bool isDark,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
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
            border: Border.all(
              color: isSelected
                  ? const Color(0xFFCCA76A)
                  : (isDark
                        ? Colors.white.withValues(alpha: 0.1)
                        : const Color(0xFFE5E7EB)),
              width: isSelected ? 1.5 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isSelected ? 0.18 : 0.10),
                blurRadius: isSelected ? 16 : 10,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              // Profile Image
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child:
                    prof.user?.profileImage != null &&
                        prof.user!.profileImage!.isNotEmpty
                    ? Image.network(
                        prof.user!.profileImage!,
                        width: 78.w,
                        height: 78.h,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Image.asset(
                          'assets/images/makeup_artist.png',
                          width: 78.w,
                          height: 78.h,
                          fit: BoxFit.cover,
                        ),
                      )
                    : Container(
                        width: 78.w,
                        height: 78.h,
                        color: isDark ? Colors.grey[800] : Colors.grey[200],
                        child: Icon(
                          Icons.person,
                          size: 38.r,
                          color: Colors.grey[500],
                        ),
                      ),
              ),
              SizedBox(width: 12.w),
              // Professional Info Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            prof.user?.name ?? 'Unknown Artist',
                            style: Theme.of(context).textTheme.titleSmall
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
                        if (total > 1) ...[
                          Container(
                            margin: EdgeInsets.only(right: 6.w),
                            padding: EdgeInsets.symmetric(
                              horizontal: 6.w,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFFCCA76A,
                              ).withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.swap_horiz_rounded,
                                  size: 11.r,
                                  color: const Color(0xFFCCA76A),
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  '${index + 1}/$total',
                                  style: TextStyle(
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFFCCA76A),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        GestureDetector(
                          onTap: () =>
                              controller.selectedProfessional.value = null,
                          child: Icon(
                            Icons.close,
                            size: 18.r,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      prof.specialization?.join(', ') ?? 'No specialization',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: isDark ? Colors.grey[400] : Colors.grey[600],
                        fontFamily: 'Urbanist',
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (prof.user?.location?.address != null &&
                        prof.user!.location!.address!.isNotEmpty) ...[
                      SizedBox(height: 2.h),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 12.r,
                            color: const Color(0xFFCCA76A),
                          ),
                          SizedBox(width: 4.w),
                          Expanded(
                            child: Text(
                              prof.user!.location!.address!,
                              style: TextStyle(
                                fontSize: 10.5.sp,
                                color: isDark
                                    ? Colors.grey[300]
                                    : Colors.grey[700],
                                fontFamily: 'Urbanist',
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          color: Colors.amber,
                          size: 16.r,
                        ),
                        SizedBox(width: 3.w),
                        Text(
                          prof.rating?.toStringAsFixed(1) ?? '0.0',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12.sp,
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF001A51),
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 7.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0x1A00B2AE),
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text(
                            '${prof.distance?.toStringAsFixed(1)} km',
                            style: TextStyle(
                              color: const Color(0xFF00B2AE),
                              fontWeight: FontWeight.bold,
                              fontSize: 11.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    SizedBox(
                      width: double.infinity,
                      height: 34.h,
                      child: ElevatedButton(
                        onPressed: () {
                          if (prof.id != null) {
                            Get.toNamed(
                              Routes.ARTIST_DETAILS,
                              arguments: {'professionalId': prof.id},
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.calendar_month_outlined,
                              size: 14.r,
                              color: Colors.white,
                            ),
                            SizedBox(width: 5.w),
                            Text(
                              'Connect with Professional',
                              style: TextStyle(
                                fontSize: 11.5.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceColor : Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.12)
              : const Color(0xFFE5E7EB),
        ),
      ),
      child: Row(
        children: [
          SizedBox(width: 12.w),
          Icon(
            Icons.search_rounded,
            color: const Color(0xFFCCA76A),
            size: 22.r,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: TextField(
              controller: controller.searchController,
              onChanged: controller.onSearchQueryChanged,
              onSubmitted: (val) {
                FocusScope.of(context).unfocus();
                controller.submitSearch(val);
              },
              textInputAction: TextInputAction.search,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.white : const Color(0xFF001A51),
                fontFamily: 'Urbanist',
              ),
              decoration: InputDecoration(
                hintText: 'Search city, area or address...',
                hintStyle: TextStyle(
                  fontSize: 13.sp,
                  color: isDark
                      ? AppColors.inputTextColor
                      : const Color(0xFF9CA3AF),
                  fontFamily: 'Urbanist',
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 12.h),
              ),
            ),
          ),
          Obx(() {
            if (controller.isSearchingLocation.value) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: SizedBox(
                  width: 16.r,
                  height: 16.r,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Color(0xFFCCA76A),
                    ),
                  ),
                ),
              );
            }
            return ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller.searchController,
              builder: (context, value, _) {
                if (value.text.isNotEmpty) {
                  return IconButton(
                    splashRadius: 18.r,
                    icon: Icon(
                      Icons.close_rounded,
                      color: isDark ? Colors.white70 : Colors.black54,
                      size: 20.r,
                    ),
                    onPressed: () {
                      controller.clearSearch();
                      FocusScope.of(context).unfocus();
                    },
                  );
                }
                return SizedBox(width: 12.w);
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSuggestionsList(BuildContext context, bool isDark) {
    return Obx(() {
      final suggestions = controller.searchSuggestions;
      if (suggestions.isEmpty) {
        return const SizedBox.shrink();
      }

      return Container(
        margin: EdgeInsets.only(top: 6.h),
        constraints: BoxConstraints(maxHeight: 220.h),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceColor : Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.16),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.12)
                : const Color(0xFFE5E7EB),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: ListView.separated(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemCount: suggestions.length,
            separatorBuilder: (context, index) => Divider(
              height: 1,
              thickness: 1,
              color: isDark
                  ? Colors.white.withValues(alpha: 0.08)
                  : const Color(0xFFF3F4F6),
            ),
            itemBuilder: (context, index) {
              final suggestion = suggestions[index];
              return Material(
                color: Colors.transparent,
                child: ListTile(
                  dense: true,
                  visualDensity: VisualDensity.compact,
                  leading: Icon(
                    Icons.location_on_outlined,
                    color: const Color(0xFFCCA76A),
                    size: 20.r,
                  ),
                  title: Text(
                    suggestion.displayName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white : const Color(0xFF001A51),
                      fontFamily: 'Urbanist',
                    ),
                  ),
                  onTap: () {
                    FocusScope.of(context).unfocus();
                    controller.selectLocationSuggestion(suggestion);
                  },
                ),
              );
            },
          ),
        ),
      );
    });
  }
}

class _UserPin extends StatelessWidget {
  const _UserPin();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Center(
        child: Container(
          width: 30.r,
          height: 30.r,
          decoration: BoxDecoration(
            color: const Color(0xFF2563EB).withValues(alpha: 0.25),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              width: 14.r,
              height: 14.r,
              decoration: BoxDecoration(
                color: const Color(0xFF2563EB),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
