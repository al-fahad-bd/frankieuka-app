import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:lavishly/app/data/models/home/top_category_item.dart';
import 'package:lavishly/app/modules/client/home/model/client_profile_model.dart';
import 'package:lavishly/app/modules/client/home/model/client_service_model.dart';
import 'package:lavishly/app/modules/client/home/model/favourite_model.dart'
    as fav;
import 'package:lavishly/core/constants/app_icons.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';
import 'package:geolocator/geolocator.dart';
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

  /// True when the client picked a location by searching (Home or Near By)
  /// or tapping the map. While true, profile reloads don't overwrite it.
  /// Cleared when they choose "Use my current location".
  final RxBool isUsingSearchedLocation = false.obs;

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
      clientMyProfile(),
      fetchProfessionals(),
      fetchFavorites(),
      fetchCurrentLocation(),
    ]);
  }

  @override
  void onInit() {
    super.onInit();
    log('🏠 CLIENT HomeController initialized');
    clientMyProfile();
    fetchProfessionals();
    fetchFavorites();
    fetchCurrentLocation();
  }

  Future<void> fetchCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return;

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return;
      }
      if (permission == LocationPermission.deniedForever) return;

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );
      latitude.value = position.latitude;
      longitude.value = position.longitude;
      log('📍 Live GPS location fetched in HomeController: ${position.latitude}, ${position.longitude}');
    } catch (e) {
      log('Error fetching location in HomeController: $e');
    }
  }

  /// Update location string and coordinates from profile data
  void _updateLocationFromProfile() {
    if (isUsingSearchedLocation.value) {
      isLoadingLocation.value = false;
      return;
    }
    final loc = clientData.value?.data?.location;
    if (loc != null) {
      if (loc.latitude != null) latitude.value = loc.latitude!;
      if (loc.longitude != null) longitude.value = loc.longitude!;

      String formattedLocation = '';
      if (loc.address != null && loc.address!.trim().isNotEmpty) {
        formattedLocation = loc.address!.trim();
      } else {
        List<String> parts = [];
        if (loc.city != null && loc.city!.trim().isNotEmpty) {
          parts.add(loc.city!.trim());
        }
        if (loc.state != null && loc.state!.trim().isNotEmpty) {
          parts.add(loc.state!.trim());
        }
        if (loc.country != null && loc.country!.trim().isNotEmpty) {
          parts.add(loc.country!.trim());
        }
        if (parts.isNotEmpty) {
          formattedLocation = parts.join(', ');
        }
      }

      if (formattedLocation.isNotEmpty) {
        currentLocation.value = formattedLocation;
      } else {
        currentLocation.value = 'No location set';
      }
    } else {
      currentLocation.value = 'No location set';
    }
    isLoadingLocation.value = false;
    log('📍 Location updated from profile: ${currentLocation.value}');
  }

  /// Refresh location by re-fetching profile
  Future<void> refreshLocation() async {
    await clientMyProfile();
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
        _updateLocationFromProfile();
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
