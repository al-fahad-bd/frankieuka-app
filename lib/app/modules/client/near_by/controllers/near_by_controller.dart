import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:frankieuka/app/modules/client/home/controllers/home_controller.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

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

    // Initial fetch if we have location
    if (homeController.latitude.value != 0.0 && homeController.longitude.value != 0.0) {
      fetchNearbyProfessionals(
        homeController.latitude.value,
        homeController.longitude.value,
      );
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
    } else {
      Get.snackbar('Location', 'Current location not found. Please enable location services.');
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
        if (responseData.data != null) {
          nearbyProfessionals.value = responseData.data!;
        }
      } else {
        log('❌ Failed to fetch nearby professionals: ${response.errorMessage}');
        Get.snackbar('Error', response.errorMessage);
      }
    } catch (e) {
      log('❌ Unexpected error fetching nearby professionals: $e');
      Get.snackbar('Error', 'An unexpected error occurred');
    } finally {
      isFetchingNearby.value = false;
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
