import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:frankieuka/app/data/models/home/professional_model.dart';
import 'package:frankieuka/app/data/models/home/top_category_item.dart';
import 'package:frankieuka/core/constants/app_icons.dart';
import 'package:frankieuka/core/services/api_services/api_exception.dart';
import 'package:frankieuka/core/services/api_services/api_service.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  //TODO: Implement HomeController

  final ApiService _apiService = ApiService();

  /// Professionals list
  final RxList<ProfessionalModel> professionals = <ProfessionalModel>[].obs;
  final RxBool isLoadingProfessionals = false.obs;
  final RxString errorMessage = ''.obs;

  /// Location
  final RxString currentLocation = 'Getting location...'.obs;
  final RxBool isLoadingLocation = true.obs;
  final RxDouble latitude = 0.0.obs;
  final RxDouble longitude = 0.0.obs;

  /// top categories controller
  final List<TopCategoryItem> categories = [
    TopCategoryItem(icon: AppIcons.hairCut, title: 'Haircut', color: Color(0xFFFD6C57)),
    TopCategoryItem(icon: AppIcons.makeup, title: 'Makeup', color: Color(0xFF615DD9)),
    TopCategoryItem(icon: AppIcons.nail, title: 'Nails', color: Color(0xFF00B2AE)),
    TopCategoryItem(icon: AppIcons.skin, title: 'Skin', color: Color(0xFFFE457C)),
    TopCategoryItem(icon: AppIcons.tattoo, title: 'Tattoo', color: Color(0xFFFE9654)),
  ];

  @override
  void onInit() {
    super.onInit();
    debugPrint('🏠 CLIENT HomeController initialized');
    fetchCurrentLocation();
    fetchProfessionals();
  }

  /// Fetch current location from device GPS
  Future<void> fetchCurrentLocation() async {
    try {
      isLoadingLocation.value = true;
      
      debugPrint('📍 Fetching current location...');

      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        currentLocation.value = 'Location services disabled';
        debugPrint('❌ Location services are disabled');
        return;
      }

      // Check location permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          currentLocation.value = 'Location permission denied';
          debugPrint('❌ Location permission denied');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        currentLocation.value = 'Location permission denied';
        debugPrint('❌ Location permissions are permanently denied');
        return;
      }

      // Get current position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      latitude.value = position.latitude;
      longitude.value = position.longitude;

      debugPrint('✅ Position: ${position.latitude}, ${position.longitude}');

      // Get address from coordinates
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        
        // Format location: City, Country or Locality
        String location = '';
        if (place.locality != null && place.locality!.isNotEmpty) {
          location = place.locality!;
        } else if (place.subAdministrativeArea != null && place.subAdministrativeArea!.isNotEmpty) {
          location = place.subAdministrativeArea!;
        } else if (place.administrativeArea != null && place.administrativeArea!.isNotEmpty) {
          location = place.administrativeArea!;
        } else {
          location = 'Unknown Location';
        }

        currentLocation.value = location;
        debugPrint('✅ Current location: $location');
        debugPrint('📍 Full address: ${place.street}, ${place.locality}, ${place.country}');
      } else {
        currentLocation.value = 'Unknown Location';
        debugPrint('⚠️ No placemarks found');
      }

    } catch (e) {
      currentLocation.value = 'San Francisco'; // Fallback
      debugPrint('❌ Error fetching location: $e');
    } finally {
      isLoadingLocation.value = false;
    }
  }

  /// Refresh location
  Future<void> refreshLocation() async {
    await fetchCurrentLocation();
  }

  /// Fetch professionals from API
  Future<void> fetchProfessionals() async {
    try {
      isLoadingProfessionals.value = true;
      errorMessage.value = '';

      debugPrint('📡 Fetching verified professionals from API...');

      final response = await _apiService.get<Map<String, dynamic>>(
        Urls.verifiedProfessionals,  // Changed to verified endpoint
      );

      debugPrint('✅ Professionals API Response received');
      debugPrint('📊 Response success: ${response?['success']}');
      debugPrint('📊 Response data length: ${(response?['data'] as List?)?.length}');

      if (response != null && response['success'] == true) {
        final List<dynamic> data = response['data'] ?? [];
        
        debugPrint('📦 Parsing ${data.length} professionals...');
        
        professionals.value = data
            .map((json) => ProfessionalModel.fromJson(json))
            .toList();

        debugPrint('✅ Loaded ${professionals.length} professionals');
        
        // Count complete profiles
        final completeProfiles = professionals.where((p) => p.isProfileComplete).length;
        debugPrint('✅ Complete profiles: $completeProfiles');
        debugPrint('⚠️ Incomplete profiles: ${professionals.length - completeProfiles}');
        
        // Log first professional for debugging
        if (professionals.isNotEmpty) {
          final first = professionals.first;
          debugPrint('👤 First professional: ${first.name}');
          debugPrint('   - Specialization: ${first.specialization}');
          debugPrint('   - Profile Image: ${first.profileImage}');
          debugPrint('   - Is Complete: ${first.isProfileComplete}');
        }
      } else {
        errorMessage.value = response?['message'] ?? 'Failed to load professionals';
        debugPrint('❌ API Error: ${errorMessage.value}');
      }
    } on ApiException catch (e) {
      errorMessage.value = e.message;
      debugPrint('❌ API Exception: ${e.message}');
    } catch (e, stackTrace) {
      errorMessage.value = 'An unexpected error occurred';
      debugPrint('❌ Unexpected Error: $e');
      debugPrint('Stack trace: $stackTrace');
    } finally {
      isLoadingProfessionals.value = false;
    }
  }

  /// Refresh professionals
  Future<void> refreshProfessionals() async {
    await fetchProfessionals();
  }
}



