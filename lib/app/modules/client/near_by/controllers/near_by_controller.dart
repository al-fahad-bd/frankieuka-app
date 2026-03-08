import 'package:flutter/material.dart';
import 'package:frankieuka/app/modules/client/home/controllers/home_controller.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

import '../../../../data/models/near_by/artist_model.dart';

class NearByController extends GetxController {
  final HomeController homeController = Get.find<HomeController>();
  final TextEditingController searchController = TextEditingController();

  final artists = <Artist>[].obs;
  final selectedArtistIndex = 0.obs;

  final Rx<LatLng> userPosition = const LatLng(37.755, -122.447).obs;

  @override
  void onInit() {
    super.onInit();
    _initializeLocation();
    loadArtists();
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
          profile!.location!.longitude!,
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
      }
    });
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

  void moveToCurrentLocation() {
    if (homeController.latitude.value != 0.0 &&
        homeController.longitude.value != 0.0) {
      userPosition.value = LatLng(
        homeController.latitude.value,
        homeController.longitude.value,
      );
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
