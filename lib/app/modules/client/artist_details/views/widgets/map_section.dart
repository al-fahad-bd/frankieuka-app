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

  const MapSection({
    super.key,
    this.initialCenter,
    this.markers,
    this.polylines,
    this.mapController,
  });

  static const LatLng defaultLocation = LatLng(37.755, -122.447);
  static const double initialZoom = 15.5;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      //height: 350.h,
      height: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: FlutterMap(
          mapController: mapController,
          options: MapOptions(
            initialCenter: initialCenter ?? defaultLocation,
            initialZoom: initialZoom,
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
                      width: 36,
                      height: 36,
                      child: const _GymPin(),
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
