import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:lavishly/app/modules/client/home/controllers/home_controller.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

import 'package:lavishly/app/modules/client/home/model/client_service_model.dart';

import '../../../../data/models/near_by/artist_model.dart';
import '../model/nearby_professional_model.dart';

class NearByController extends GetxController {
  final HomeController homeController = Get.find<HomeController>();
  final TextEditingController searchController = TextEditingController();
  final MapController mapController = MapController();
  final NetworkCaller _networkCaller = NetworkCaller();

  final artists = <Artist>[].obs;
  final nearbyProfessionals = <NearbyProfessionalData>[].obs;
  final Rx<NearbyProfessionalData?> selectedProfessional = Rx<NearbyProfessionalData?>(null);
  final selectedArtistIndex = 0.obs;
  final isFetchingNearby = false.obs;

  final Rx<LatLng> userPosition = const LatLng(37.755, -122.447).obs;

  @override
  void onInit() {
    super.onInit();
    _initializeLocation();
    _setupPositionListener();
    loadArtists();
  }

  void _setupPositionListener() {
    // Automatically move map when userPosition changes
    ever(userPosition, (LatLng position) {
      mapController.move(position, 15.5);
    });
  }

  void _initializeLocation() {
    // Priority 1: Live current location from HomeController
    if (homeController.latitude.value != 0.0 &&
        homeController.longitude.value != 0.0) {
      userPosition.value = LatLng(
        homeController.latitude.value,
        homeController.longitude.value,
      );
      fetchNearbyProfessionals(
        homeController.latitude.value,
        homeController.longitude.value,
      );
    }
    // Priority 2: Profile location
    else {
      final profile = homeController.clientData.value?.data;
      if (profile?.location?.latitude != null &&
          profile?.location?.longitude != null) {
        userPosition.value = LatLng(
          profile!.location!.latitude!,
          profile.location!.longitude!,
        );
      }
      // Priority 3: Fetch live GPS location
      fetchCurrentDeviceLocation();
    }

    // Listen to changes in live location
    everAll([homeController.latitude, homeController.longitude], (_) {
      if (homeController.latitude.value != 0.0 &&
          homeController.longitude.value != 0.0) {
        userPosition.value = LatLng(
          homeController.latitude.value,
          homeController.longitude.value,
        );
        // Also fetch nearby when live location updates
        fetchNearbyProfessionals(
          homeController.latitude.value,
          homeController.longitude.value,
        );
      }
    });
  }

  /// Fetch live location using Geolocator
  Future<bool> fetchCurrentDeviceLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar(
          'Location Service',
          'Location services are disabled. Please enable location services in device settings.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return false;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Get.snackbar(
            'Permission Denied',
            'Location permissions are denied.',
            snackPosition: SnackPosition.BOTTOM,
          );
          return false;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar(
          'Permission Denied',
          'Location permissions are permanently denied. Please enable them in settings.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return false;
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );

      homeController.latitude.value = position.latitude;
      homeController.longitude.value = position.longitude;
      userPosition.value = LatLng(position.latitude, position.longitude);

      await fetchNearbyProfessionals(position.latitude, position.longitude);
      return true;
    } catch (e) {
      log('Error fetching current device location: $e');
      return false;
    }
  }

  void loadArtists() {
    // Sample data based on the map image
    artists.value = [
      Artist(
        id: '1',
        name: 'River Park Artist',
        location: 'River Park Shopping Center',
        position: LatLng(36.7698, -119.7951),
        imageUrl: 'https://via.placeholder.com/150',
      ),
      Artist(
        id: '2',
        name: 'Kaiser Artist',
        location: 'Kaiser Permanente Fresno Medical Center',
        position: LatLng(36.7578, -119.7751),
        imageUrl: 'https://via.placeholder.com/150',
      ),
      Artist(
        id: '3',
        name: 'Costco Artist',
        location: 'Costco Wholesale',
        position: LatLng(36.7458, -119.7871),
        imageUrl: 'https://via.placeholder.com/150',
      ),
      Artist(
        id: '4',
        name: 'DeMillan Salon Artist',
        location: 'DeMillan Salon',
        position: LatLng(36.7278, -119.7771),
        imageUrl: 'https://via.placeholder.com/150',
      ),
    ];
  }

  void onArtistCardTapped(int index) {
    selectedArtistIndex.value = index;
    userPosition.value = artists[index].position;
  }

  Future<void> moveToCurrentLocation() async {
    bool success = await fetchCurrentDeviceLocation();
    if (!success) {
      if (homeController.latitude.value != 0.0 &&
          homeController.longitude.value != 0.0) {
        userPosition.value = LatLng(
          homeController.latitude.value,
          homeController.longitude.value,
        );

        await fetchNearbyProfessionals(
          homeController.latitude.value,
          homeController.longitude.value,
        );
      }
    }
  }

  Future<void> fetchNearbyProfessionals(double latitude, double longitude) async {
    try {
      isFetchingNearby.value = true;
      final body = {
        "latitude": latitude,
        "longitude": longitude,
      };

      log('📡 Fetching nearby professionals with body: $body');

      final response = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.nearBy}',
        body: body,
      );

      if (response.isSuccess && response.responseData != null) {
        log('✅ Nearby professionals fetched successfully');
        final responseData = NearbyProfessionalResponse.fromJson(response.responseData!);
        if (responseData.data != null && responseData.data!.isNotEmpty) {
          nearbyProfessionals.value = responseData.data!;
          log('✅ Loaded ${nearbyProfessionals.length} professionals from POST /nearby');
        } else {
          log('⚠️ POST /nearby returned empty list. Falling back to GET /professionals...');
          await _fetchFallbackProfessionals(latitude, longitude);
        }
      } else {
        log('❌ Failed to fetch nearby professionals, trying fallback: ${response.errorMessage}');
        await _fetchFallbackProfessionals(latitude, longitude);
      }
    } catch (e) {
      log('❌ Unexpected error fetching nearby professionals: $e');
      await _fetchFallbackProfessionals(latitude, longitude);
    } finally {
      isFetchingNearby.value = false;
      _autoCenterMapIfProfessionalsExist();
    }
  }

  Future<void> _fetchFallbackProfessionals(double userLat, double userLng) async {
    try {
      log('📡 Fetching all verified professionals via GET /professionals');
      final response = await _networkCaller.getRequest(
        url: '${Urls.baseUrl}${Urls.professionals}',
      );

      if (response.isSuccess && response.responseData != null) {
        final serviceResponse = ClientServiceModel.fromJson(response.responseData!);
        final list = serviceResponse.data ?? [];

        List<NearbyProfessionalData> fallbackList = [];
        for (var item in list) {
          final loc = item.user?.location;
          double? pLat = loc?.latitude;
          double? pLng = loc?.longitude;

          double distance = 0.0;
          if (pLat != null && pLng != null && userLat != 0.0 && userLng != 0.0) {
            distance = Geolocator.distanceBetween(userLat, userLng, pLat, pLng) / 1000;
          }

          fallbackList.add(
            NearbyProfessionalData(
              id: item.id,
              userId: item.userId,
              specialization: item.specialization,
              workingDays: item.workingDays,
              startTime: item.startTime,
              endTime: item.endTime,
              bio: item.bio,
              experience: item.experience,
              rating: item.rating,
              totalReviews: item.totalReviews,
              isAvailable: item.isAvailable,
              verification: item.verification,
              earnings: item.earnings,
              createdAt: item.createdAt,
              updatedAt: item.updatedAt,
              user: NearbyUser(
                id: item.user?.id,
                name: item.user?.name,
                profileImage: item.user?.profileImage,
                location: NearbyLocation(
                  latitude: pLat,
                  longitude: pLng,
                  address: loc?.address,
                  city: loc?.city,
                  state: loc?.state,
                  country: loc?.country,
                ),
              ),
              distance: distance,
            ),
          );
        }

        nearbyProfessionals.value = fallbackList;
        log('✅ Loaded ${fallbackList.length} professionals via fallback GET /professionals');
      } else {
        log('❌ Fallback GET /professionals failed: ${response.errorMessage}');
      }
    } catch (e) {
      log('❌ Fallback error fetching professionals: $e');
    }
  }

  void _autoCenterMapIfProfessionalsExist() {
    if (nearbyProfessionals.isNotEmpty) {
      final profWithLoc = nearbyProfessionals.firstWhereOrNull(
        (p) => p.user?.location?.latitude != null && p.user?.location?.longitude != null,
      );

      if (profWithLoc != null) {
        final profLat = profWithLoc.user!.location!.latitude!;
        final profLng = profWithLoc.user!.location!.longitude!;
        log('🎯 Auto centering map on professional location: $profLat, $profLng');
        userPosition.value = LatLng(profLat, profLng);
      }
    }
  }

  Future<void> searchLocation(String query) async {
    if (query.isEmpty) return;
    try {
      List<geocoding.Location> locations = await geocoding.locationFromAddress(
        query,
      );
      if (locations.isNotEmpty) {
        userPosition.value = LatLng(
          locations[0].latitude,
          locations[0].longitude,
        );
      } else {
        Get.snackbar(
          'Error',
          'Location not found',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Could not find location: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
