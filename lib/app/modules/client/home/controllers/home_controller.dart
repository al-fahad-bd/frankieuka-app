import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:frankieuka/app/data/models/home/top_category_item.dart';
import 'package:frankieuka/app/modules/client/home/model/client_profile_model.dart';
import 'package:frankieuka/app/modules/client/home/model/client_service_model.dart';
import 'package:frankieuka/app/modules/client/home/model/favourite_model.dart'
    as fav;
import 'package:frankieuka/core/constants/app_icons.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();

  /// Professionals list (from /services API)
  final RxList<Data> clientServices = <Data>[].obs;
  final RxBool isLoadingProfessionals = false.obs;
  final RxString errorMessage = ''.obs;
  final Rxn<ClientProfileModel> clientData = Rxn<ClientProfileModel>();

  /// Bookmarks/Favorites
  final RxSet<String> bookmarkedUserIds = <String>{}.obs;
  final RxList<fav.Data> favoriteProfessionals = <fav.Data>[].obs;

  /// Location
  final RxString currentLocation = 'Getting location...'.obs;
  final RxBool isLoadingLocation = true.obs;
  final RxDouble latitude = 0.0.obs;
  final RxDouble longitude = 0.0.obs;
  final isLoading = false.obs;

  /// top categories controller
  final List<TopCategoryItem> categories = const [
    TopCategoryItem(
      icon: AppIcons.hairCut,
      title: 'Haircut',
      color: Color(0xFFFD6C57),
    ),
    TopCategoryItem(
      icon: AppIcons.makeup,
      title: 'Makeup',
      color: Color(0xFF615DD9),
    ),
    TopCategoryItem(
      icon: AppIcons.nail,
      title: 'Nails',
      color: Color(0xFF00B2AE),
    ),
    TopCategoryItem(
      icon: AppIcons.skin,
      title: 'Skin',
      color: Color(0xFFFE457C),
    ),
    TopCategoryItem(
      icon: AppIcons.tattoo,
      title: 'Tattoo',
      color: Color(0xFFFE9654),
    ),
  ];

  Future<void> onRefresh() async {
    await Future.wait([
      refreshLocation(),
      clientMyProfile(),
      fetchProfessionals(),
      fetchFavorites(),
    ]);
  }

  @override
  void onInit() {
    super.onInit();
    log('🏠 CLIENT HomeController initialized');
    clientMyProfile();
    fetchCurrentLocation();
    fetchProfessionals();
    fetchFavorites();
  }

  /// Fetch current location from device GPS
  Future<void> fetchCurrentLocation() async {
    try {
      isLoadingLocation.value = true;

      log('📍 Fetching current location...');

      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        currentLocation.value = 'Location services disabled';
        // Get.snackbar(
        //   'Location Service',
        //   'Location services are disabled. Please enable them.',
        //   backgroundColor: Colors.red,
        //   colorText: Colors.white,
        // );
        log('❌ Location services are disabled');
        return;
      }

      // Check location permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          currentLocation.value = 'Location permission denied';
          log('❌ Location permission denied');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        currentLocation.value = 'Location (Permanent Deny)';
        // Get.snackbar(
        //   'Location Permission',
        //   'Location permissions are permanently denied. Please enable them from settings.',
        //   backgroundColor: Colors.red,
        //   colorText: Colors.white,
        // );
        log('❌ Location permissions are permanently denied');
        return;
      }

      // Get current position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      latitude.value = position.latitude;
      longitude.value = position.longitude;

      log('✅ Position: ${position.latitude}, ${position.longitude}');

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
        } else if (place.subAdministrativeArea != null &&
            place.subAdministrativeArea!.isNotEmpty) {
          location = place.subAdministrativeArea!;
        } else if (place.administrativeArea != null &&
            place.administrativeArea!.isNotEmpty) {
          location = place.administrativeArea!;
        } else {
          location = 'Unknown Location';
        }

        currentLocation.value = location;
        log('✅ Current location: $location');
        Get.snackbar(
          'Location Updated',
          'Current location: $location',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: const Duration(seconds: 2),
        );
      } else {
        currentLocation.value = 'Unknown Location';
        log('⚠️ No placemarks found');
      }
    } catch (e) {
      currentLocation.value = 'San Francisco'; // Fallback
      log('❌ Error fetching location: $e');
      Get.snackbar(
        'Location Error',
        'Could not refresh location. Using fallback.',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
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

      log('📡 Fetching verified professionals from API...');

      final response = await _networkCaller.getRequest(
        url: '${Urls.baseUrl}${Urls.professionals}',
      );

      log('✅ Professionals API Response received');
      log('📊 Response success: ${response.isSuccess}');
      log(
        '📊 Response data length: ${(response.responseData?['data'] as List?)?.length}',
      );

      if (response.isSuccess && response.responseData != null) {
        final serviceResponse = ClientServiceModel.fromJson(
          response.responseData!,
        );
        clientServices.value = serviceResponse.data ?? [];
        log('✅ Loaded ${clientServices.length} professionals from services');
      } else {
        errorMessage.value = response.errorMessage;
        log('❌ API Error: ${errorMessage.value}');
      }
    } catch (e, stackTrace) {
      errorMessage.value = 'An unexpected error occurred';
      log('❌ Unexpected Error: $e');
      log('Stack trace: $stackTrace');
    } finally {
      isLoadingProfessionals.value = false;
    }
  }

  Future<void> clientMyProfile() async {
    isLoading.value = true;
    try {
      final response = await NetworkCaller().getRequest(
        url: '${Urls.baseUrl}${Urls.getProfile}',
      );
      if (response.isSuccess) {
        final profileData = ClientProfileModel.fromJson(response.responseData!);
        clientData.value = profileData;
        log("Client Profile fetched successfully: $profileData");
      } else {
        log('Client Profile fetch failed: ${response.errorMessage}');
      }
    } catch (e) {
      log('Error fetching client profile: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Refresh professionals
  Future<void> refreshProfessionals() async {
    await fetchProfessionals();
  }

  /// Toggle Favorite/Bookmark
  Future<void> toggleFavorite(String userId) async {
    if (userId.isEmpty) return;

    // Optimistically toggle UI
    final isCurrentlyBookmarked = bookmarkedUserIds.contains(userId);
    if (isCurrentlyBookmarked) {
      bookmarkedUserIds.remove(userId);
    } else {
      bookmarkedUserIds.add(userId);
    }

    try {
      final String url = isCurrentlyBookmarked
          ? '${Urls.baseUrl}${Urls.deleteFavourite.replaceAll('user-id', userId)}'
          : '${Urls.baseUrl}${Urls.favourite.replaceAll('user-id', userId)}';

      final response = isCurrentlyBookmarked
          ? await _networkCaller.deleteRequest(url: url)
          : await _networkCaller.postRequest(url: url);

      if (!response.isSuccess) {
        // Rollback on failure
        if (isCurrentlyBookmarked) {
          bookmarkedUserIds.add(userId);
        } else {
          bookmarkedUserIds.remove(userId);
        }
        log('❌ Favorite toggle failed: ${response.errorMessage}');
        Get.snackbar(
          'Error',
          'Failed to update favorite',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        log('✅ Favorite toggled for user: $userId');
        fetchFavorites(); // Refresh list after toggle
      }
    } catch (e) {
      // Rollback on catch
      if (isCurrentlyBookmarked) {
        bookmarkedUserIds.add(userId);
      } else {
        bookmarkedUserIds.remove(userId);
      }
      log('❌ Error toggling favorite: $e');
    }
  }

  /// Fetch all favorite professionals
  Future<void> fetchFavorites() async {
    try {
      final response = await _networkCaller.getRequest(
        url: '${Urls.baseUrl}${Urls.getfavourits}',
      );

      if (response.isSuccess && response.responseData != null) {
        final favResponse = fav.FavouriteModel.fromJson(response.responseData!);
        final favList = favResponse.data ?? [];

        favoriteProfessionals.assignAll(favList);

        // Update the set of bookmarked user IDs for UI sync
        bookmarkedUserIds.assignAll(
          favList.where((e) => e.userId != null).map((e) => e.userId!).toSet(),
        );

        log('✅ Loaded ${bookmarkedUserIds.length} favorites');
      }
    } catch (e) {
      log('❌ Error fetching favorites: $e');
    }
  }
}
