import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lavishly/app/modules/client/near_by/controllers/near_by_controller.dart';
import 'package:lavishly/app/modules/client/near_by/model/location_suggestion.dart';
import 'package:lavishly/app/modules/parent_screen/controllers/parent_screen_controller.dart';
import 'package:lavishly/core/constants/app_colors.dart';

/// Bottom sheet opened from the location on Home. Lets the client search any
/// address/area (not only where they are) and then shows the stylists there
/// on the Near By tab.
class LocationSearchSheet extends StatefulWidget {
  const LocationSearchSheet({super.key});

  static Future<void> show() {
    return Get.bottomSheet(
      const LocationSearchSheet(),
      isScrollControlled: true,
      ignoreSafeArea: false,
    );
  }

  @override
  State<LocationSearchSheet> createState() => _LocationSearchSheetState();
}

class _LocationSearchSheetState extends State<LocationSearchSheet> {
  final NearByController nearBy = Get.find<NearByController>();
  final TextEditingController _textController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    nearBy.searchSuggestions.clear();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _textController.dispose();
    super.dispose();
  }

  // OpenStreetMap allows ~1 request/second, so wait until typing pauses.
  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () {
      nearBy.onSearchQueryChanged(value);
    });
  }

  void _showResultsOnNearBy() {
    if (Get.isRegistered<ParentScreenController>()) {
      Get.find<ParentScreenController>().changeIndex(1);
    }
  }

  Future<void> _select(LocationSuggestion suggestion) async {
    Get.back();
    _showResultsOnNearBy();
    await nearBy.selectLocationSuggestion(suggestion);
  }

  Future<void> _submit(String query) async {
    if (query.trim().isEmpty) return;
    Get.back();
    _showResultsOnNearBy();
    await nearBy.submitSearch(query.trim());
  }

  Future<void> _useCurrentLocation() async {
    Get.back();
    _showResultsOnNearBy();
    await nearBy.moveToCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : const Color(0xFF001A51);
    final subColor = isDark ? Colors.white60 : const Color(0xFF717182);

    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceColor : Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: subColor.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'Change location',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: textColor,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Search any address or area to find stylists there.',
            style: TextStyle(fontSize: 13.sp, color: subColor),
          ),
          SizedBox(height: 14.h),
          TextField(
            controller: _textController,
            autofocus: true,
            textInputAction: TextInputAction.search,
            onChanged: _onChanged,
            onSubmitted: _submit,
            style: TextStyle(color: textColor),
            decoration: InputDecoration(
              hintText: 'Search address, postcode or area',
              hintStyle: TextStyle(color: subColor),
              prefixIcon: Icon(Icons.search, color: AppColors.primaryColor),
              suffixIcon: Obx(
                () => nearBy.isSearchingLocation.value
                    ? Padding(
                        padding: EdgeInsets.all(14.r),
                        child: SizedBox(
                          width: 16.r,
                          height: 16.r,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
              filled: true,
              fillColor: isDark
                  ? Colors.white.withValues(alpha: 0.06)
                  : const Color(0xFFF5F6F8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.my_location, color: AppColors.primaryColor),
            title: Text(
              'Use my current location',
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            onTap: _useCurrentLocation,
          ),
          Divider(color: subColor.withValues(alpha: 0.2), height: 1),
          Expanded(
            child: Obx(() {
              final items = nearBy.searchSuggestions.toList();
              if (items.isEmpty) return const SizedBox.shrink();
              return ListView.separated(
                padding: EdgeInsets.only(top: 4.h),
                itemCount: items.length,
                separatorBuilder: (_, _) =>
                    Divider(color: subColor.withValues(alpha: 0.15), height: 1),
                itemBuilder: (_, i) {
                  final s = items[i];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.location_on_outlined,
                      color: AppColors.primaryColor,
                    ),
                    title: Text(
                      s.displayName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: textColor, fontSize: 14.sp),
                    ),
                    onTap: () => _select(s),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
