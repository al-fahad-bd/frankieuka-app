import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';

import '../../../../../../core/constants/app_colors.dart';

class MapSection extends StatelessWidget {
  final LatLng? initialCenter;
  final List<Marker>? markers;
  final List<Polyline>? polylines;
  final MapController? mapController;
  final double? height;

  final String? label;
  final void Function(TapPosition tapPosition, LatLng point)? onTap;
  final VoidCallback? onMapReady;

  const MapSection({
    super.key,
    this.initialCenter,
    this.markers,
    this.polylines,
    this.mapController,
    this.height,
    this.label,
    this.onTap,
    this.onMapReady,
  });

  static const LatLng defaultLocation = LatLng(23.8103, 90.4125);
  static const double initialZoom = 15.5;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: height ?? 350.h,
      margin: height == null
          ? EdgeInsets.symmetric(horizontal: 16.w)
          : EdgeInsets.zero,
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceColor : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: FlutterMap(
          mapController: mapController,
          options: MapOptions(
            initialCenter: initialCenter ?? defaultLocation,
            initialZoom: initialZoom,
            onTap: onTap,
            onMapReady: onMapReady,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
            ),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.gym.app',
              maxZoom: 20,
            ),
            if (polylines != null && polylines!.isNotEmpty)
              PolylineLayer(polylines: polylines!),
            MarkerLayer(
              markers:
                  markers ??
                  [
                    Marker(
                      point: initialCenter ?? defaultLocation,
                      width: 120.w,
                      height: 80.h,
                      alignment: Alignment.bottomCenter,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (label != null)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 4.h,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFCCA76A),
                                borderRadius: BorderRadius.circular(8.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Text(
                                label!,
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          const _GymPin(),
                        ],
                      ),
                    ),
                  ],
            ),
          ],
        ),
      ),
    );
  }
}

// Red pin with shadow
class _GymPin extends StatelessWidget {
  const _GymPin();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Icon(Icons.location_on, color: Colors.red, size: 30.r),
    );
  }
}
