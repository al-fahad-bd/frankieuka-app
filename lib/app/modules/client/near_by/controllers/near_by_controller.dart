import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lavishly/app/modules/client/home/controllers/home_controller.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

import 'package:lavishly/app/modules/client/home/model/client_service_model.dart';
import 'package:lavishly/app/modules/client/home/model/client_profile_model.dart';

import '../../../../data/models/near_by/artist_model.dart';
import '../model/location_suggestion.dart';
import '../model/nearby_professional_model.dart';
import 'package:lavishly/core/utils/location_helper.dart';

class NearByController extends GetxController {
  final HomeController homeController = Get.find<HomeController>();
  final TextEditingController searchController = TextEditingController();
  final MapController mapController = MapController();
  final NetworkCaller _networkCaller = NetworkCaller();

  final artists = <Artist>[].obs;
  final nearbyProfessionals = <NearbyProfessionalData>[].obs;
  final Rx<NearbyProfessionalData?> selectedProfessional =
      Rx<NearbyProfessionalData?>(null);
  final selectedArtistIndex = 0.obs;
  final isFetchingNearby = false.obs;
  final RxString currentAddress = ''.obs;

  final searchSuggestions = <LocationSuggestion>[].obs;
  final isSearchingLocation = false.obs;

  final Rx<LatLng> userPosition = const LatLng(23.8103, 90.4125).obs;
  bool isMapReady = false;

  final Map<String, Map<String, dynamic>> _userLocationCache = {};
  late final PageController pageController;

  void onMapReady() {
    isMapReady = true;
    if (selectedProfessional.value != null) {
      _adjustMapCamera(
        userPosition.value.latitude,
        userPosition.value.longitude,
        selectedProfessional.value!,
      );
    } else {
      moveMap(userPosition.value);
    }
  }

  void moveMap(LatLng position, [double? zoom]) {
    if (!isMapReady) return;
    try {
      double targetZoom = zoom ?? 15.0;
      try {
        final currentZoom = mapController.camera.zoom;
        if (currentZoom > 0 && zoom == null) targetZoom = currentZoom;
      } catch (_) {}
      mapController.move(position, targetZoom);
    } catch (e) {
      log('Could not move map: $e');
    }
  }

  void selectProfessional(
    NearbyProfessionalData prof, {
    bool animatePage = true,
  }) {
    selectedProfessional.value = prof;
    _adjustMapCamera(
      userPosition.value.latitude,
      userPosition.value.longitude,
      prof,
    );

    if (animatePage) {
      final index = nearbyProfessionals.indexWhere((p) => p.id == prof.id);
      if (index != -1) {
        if (pageController.hasClients) {
          if (pageController.page?.round() != index) {
            pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeInOutCubic,
            );
          }
        } else {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (pageController.hasClients) {
              try {
                pageController.jumpToPage(index);
              } catch (_) {}
            }
          });
        }
      }
    }
  }

  void _adjustMapCamera(
    double userLat,
    double userLng,
    NearbyProfessionalData prof,
  ) {
    if (!isMapReady) return;
    final pLat = prof.user?.location?.latitude;
    final pLng = prof.user?.location?.longitude;
    if (pLat != null && pLng != null && pLat != 0.0 && pLng != 0.0) {
      final dist = prof.distance ?? 0.0;
      double targetZoom;
      if (dist <= 2.0) {
        targetZoom = 15.0;
      } else if (dist <= 6.0) {
        targetZoom = 13.5;
      } else if (dist <= 15.0) {
        targetZoom = 12.0;
      } else if (dist <= 40.0) {
        targetZoom = 10.5;
      } else {
        targetZoom = 9.0;
      }
      final midLat = (userLat + pLat) / 2;
      final midLng = (userLng + pLng) / 2;
      moveMap(LatLng(midLat, midLng), targetZoom);
    }
  }

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(viewportFraction: 0.88);
    _prefillFromCachedProfile();
    _setupPositionListener();
    _listenToProfileChanges();
    _syncAddressToHome();
    _initializeLocation();
    loadArtists();
  }

  void _prefillFromCachedProfile() {
    final cachedLoc = homeController.clientData.value?.data?.location;
    if (cachedLoc?.latitude != null &&
        cachedLoc?.longitude != null &&
        cachedLoc!.latitude! != 0.0 &&
        cachedLoc.longitude! != 0.0) {
      userPosition.value = LatLng(cachedLoc.latitude!, cachedLoc.longitude!);
      if (cachedLoc.address != null && cachedLoc.address!.trim().isNotEmpty) {
        currentAddress.value = cachedLoc.address!.trim();
      } else {
        final parts = <String>[];
        if (cachedLoc.city != null && cachedLoc.city!.trim().isNotEmpty) {
          parts.add(cachedLoc.city!.trim());
        }
        if (cachedLoc.state != null && cachedLoc.state!.trim().isNotEmpty) {
          parts.add(cachedLoc.state!.trim());
        }
        if (cachedLoc.country != null && cachedLoc.country!.trim().isNotEmpty) {
          parts.add(cachedLoc.country!.trim());
        }
        if (parts.isNotEmpty) {
          currentAddress.value = parts.join(', ');
        }
      }
    }
  }

  /// Keep the location shown on Home in sync with the one used here.
  void _syncAddressToHome() {
    ever(currentAddress, (String address) {
      if (address.trim().isNotEmpty) {
        homeController.currentLocation.value = address.trim();
        homeController.isLoadingLocation.value = false;
      }
    });
  }

  /// Marks a location the client chose (search or map tap) so profile
  /// reloads don't snap it back.
  void _useChosenLocation(LatLng point) {
    homeController.isUsingSearchedLocation.value = true;
    homeController.latitude.value = point.latitude;
    homeController.longitude.value = point.longitude;
  }

  void _listenToProfileChanges() {
    ever(homeController.clientData, (profile) {
      final loc = profile?.data?.location;
      if (loc?.latitude != null &&
          loc?.longitude != null &&
          loc!.latitude! != 0.0 &&
          loc.longitude! != 0.0) {
        _applyProfileLocation(
          loc.latitude!,
          loc.longitude!,
          loc.address,
          loc.city,
          loc.state,
          loc.country,
        );
      }
    });
  }

  void _setupPositionListener() {
    // Automatically move map when userPosition changes and map is mounted
    ever(userPosition, (LatLng position) {
      if (selectedProfessional.value != null) {
        _adjustMapCamera(
          position.latitude,
          position.longitude,
          selectedProfessional.value!,
        );
      } else {
        moveMap(position);
      }
    });
  }

  void _initializeLocation() async {
    // 1. Prioritize user profile location on entry (do not fetch live device GPS automatically)
    bool hasProfileLoc = await fetchProfileLocation();
    // 2. Only if the profile has no coordinates or address, fall back to device GPS
    if (!hasProfileLoc && !homeController.isUsingSearchedLocation.value) {
      await fetchCurrentDeviceLocation(showErrors: false);
    }
  }

  Future<bool> fetchProfileLocation() async {
    try {
      // 1. Check if HomeController already cached clientData
      final cachedProfile = homeController.clientData.value?.data;
      if (cachedProfile?.location?.latitude != null &&
          cachedProfile?.location?.longitude != null &&
          cachedProfile!.location!.latitude! != 0.0 &&
          cachedProfile.location!.longitude! != 0.0) {
        final loc = cachedProfile.location!;
        _applyProfileLocation(
          loc.latitude!,
          loc.longitude!,
          loc.address,
          loc.city,
          loc.state,
          loc.country,
        );
      }

      // 2. Fetch directly from GET /users/profile to ensure freshest data
      log(
        '📡 Fetching user profile location via GET ${Urls.baseUrl}${Urls.getProfile}',
      );
      final response = await _networkCaller.getRequest(
        url: '${Urls.baseUrl}${Urls.getProfile}',
      );

      if (response.isSuccess && response.responseData != null) {
        try {
          homeController.clientData.value = ClientProfileModel.fromJson(
            response.responseData!,
          );
        } catch (_) {}

        final data = response.responseData!['data'];
        if (data is Map<String, dynamic> &&
            data['location'] is Map<String, dynamic>) {
          final loc = data['location'] as Map<String, dynamic>;
          double? lat;
          double? lng;
          if (loc['latitude'] != null) {
            lat = double.tryParse(loc['latitude'].toString());
          }
          if (loc['longitude'] != null) {
            lng = double.tryParse(loc['longitude'].toString());
          }
          String? address = loc['address']?.toString();
          String? city = loc['city']?.toString();
          String? state = loc['state']?.toString();
          String? country = loc['country']?.toString();

          // If coordinates are missing but address is available, geocode it
          if ((lat == null || lng == null || (lat == 0.0 && lng == 0.0)) &&
              address != null &&
              address.trim().isNotEmpty) {
            final geocoded = await LocationHelper.geocodeAddress(
              address.trim(),
            );
            lat = geocoded['latitude'];
            lng = geocoded['longitude'];
            city ??= geocoded['city'];
            state ??= geocoded['state'];
            country ??= geocoded['country'];
          }

          if (lat != null && lng != null && lat != 0.0 && lng != 0.0) {
            _applyProfileLocation(lat, lng, address, city, state, country);
            return true;
          }
        }
      }

      if (cachedProfile?.location?.latitude != null &&
          cachedProfile?.location?.longitude != null &&
          cachedProfile!.location!.latitude! != 0.0 &&
          cachedProfile.location!.longitude! != 0.0) {
        return true;
      }
    } catch (e) {
      log('Error fetching profile location: $e');
    }

    // Fallback if profile has no coordinates: fetch with current default
    fetchNearbyProfessionals(
      userPosition.value.latitude,
      userPosition.value.longitude,
    );
    return false;
  }

  void _applyProfileLocation(
    double lat,
    double lng,
    String? address,
    String? city,
    String? state,
    String? country,
  ) {
    // The client picked another location; don't overwrite it with the profile.
    if (homeController.isUsingSearchedLocation.value) return;

    final bool positionChanged =
        (userPosition.value.latitude != lat ||
        userPosition.value.longitude != lng);

    userPosition.value = LatLng(lat, lng);
    homeController.latitude.value = lat;
    homeController.longitude.value = lng;

    if (address != null && address.trim().isNotEmpty) {
      currentAddress.value = address.trim();
    } else {
      final parts = <String>[];
      if (city != null && city.trim().isNotEmpty) parts.add(city.trim());
      if (state != null &&
          state.trim().isNotEmpty &&
          !parts.contains(state.trim())) {
        parts.add(state.trim());
      }
      if (country != null &&
          country.trim().isNotEmpty &&
          !parts.contains(country.trim())) {
        parts.add(country.trim());
      }

      if (parts.isNotEmpty) {
        currentAddress.value = parts.join(', ');
      } else {
        updateAddressFromCoordinates(lat, lng);
      }
    }

    if (currentAddress.value.isNotEmpty) {
      homeController.currentLocation.value = currentAddress.value;
    }

    moveMap(userPosition.value);
    log('📍 Location set from profile: $lat, $lng (${currentAddress.value})');

    if (positionChanged || nearbyProfessionals.isEmpty) {
      fetchNearbyProfessionals(lat, lng);
    }
  }

  /// Fetch live location using Geolocator
  Future<bool> fetchCurrentDeviceLocation({bool showErrors = false}) async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (showErrors) {
          Get.snackbar(
            'Location Service',
            'Location services are disabled. Please enable GPS in device settings.',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
        return false;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (showErrors) {
            Get.snackbar(
              'Permission Denied',
              'Location permission denied.',
              snackPosition: SnackPosition.BOTTOM,
            );
          }
          return false;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        if (showErrors) {
          Get.snackbar(
            'Permission Denied',
            'Location permission permanently denied. Please enable in settings.',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
        return false;
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      log('📍 Live GPS fetched: ${position.latitude}, ${position.longitude}');
      homeController.latitude.value = position.latitude;
      homeController.longitude.value = position.longitude;
      userPosition.value = LatLng(position.latitude, position.longitude);

      await updateAddressFromCoordinates(position.latitude, position.longitude);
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

  Future<void> onMapTapped(LatLng point) async {
    log('🗺️ User tapped map at: ${point.latitude}, ${point.longitude}');
    _useChosenLocation(point);
    searchSuggestions.clear();
    selectedProfessional.value = null;
    userPosition.value = point;
    updateAddressFromCoordinates(point.latitude, point.longitude);
    await fetchNearbyProfessionals(point.latitude, point.longitude);
  }

  Future<void> updateAddressFromCoordinates(double lat, double lng) async {
    try {
      List<geocoding.Placemark> placemarks = await geocoding
          .placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        final parts = <String>[];
        if (place.name != null &&
            place.name!.trim().isNotEmpty &&
            place.name != place.street) {
          parts.add(place.name!.trim());
        }
        if (place.street != null && place.street!.trim().isNotEmpty) {
          parts.add(place.street!.trim());
        }
        if (place.subLocality != null &&
            place.subLocality!.trim().isNotEmpty &&
            !parts.contains(place.subLocality!.trim())) {
          parts.add(place.subLocality!.trim());
        }
        if (place.locality != null &&
            place.locality!.trim().isNotEmpty &&
            !parts.contains(place.locality!.trim())) {
          parts.add(place.locality!.trim());
        }
        if (place.administrativeArea != null &&
            place.administrativeArea!.trim().isNotEmpty &&
            !parts.contains(place.administrativeArea!.trim())) {
          parts.add(place.administrativeArea!.trim());
        }
        if (place.country != null &&
            place.country!.trim().isNotEmpty &&
            !parts.contains(place.country!.trim())) {
          parts.add(place.country!.trim());
        }
        if (parts.isNotEmpty) {
          currentAddress.value = parts.join(', ');
        }
      }
    } catch (e) {
      log('Reverse geocoding error: $e');
    }
  }

  Future<void> moveToCurrentLocation() async {
    homeController.isUsingSearchedLocation.value = false;
    searchController.clear();
    searchSuggestions.clear();
    currentAddress.value = '';
    bool success = await fetchCurrentDeviceLocation(showErrors: true);
    if (!success) {
      await fetchProfileLocation();
    }
  }

  Future<void> fetchNearbyProfessionals(
    double latitude,
    double longitude,
  ) async {
    if (latitude == 0.0 || longitude == 0.0) return;

    try {
      isFetchingNearby.value = true;
      final body = {"latitude": latitude, "longitude": longitude};

      log('📡 Fetching nearby professionals with body: $body');

      final response = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.nearBy}',
        body: body,
      );

      if (response.isSuccess && response.responseData != null) {
        log('✅ Nearby professionals response received');
        final responseData = NearbyProfessionalResponse.fromJson(
          response.responseData!,
        );
        final rawList = responseData.data ?? [];

        final filtered = <NearbyProfessionalData>[];
        for (var prof in rawList) {
          double? pLat = prof.user?.location?.latitude;
          double? pLng = prof.user?.location?.longitude;
          double dist = prof.distance?.toDouble() ?? 0.0;
          if (pLat != null && pLng != null && pLat != 0.0 && pLng != 0.0) {
            dist =
                Geolocator.distanceBetween(latitude, longitude, pLat, pLng) /
                1000;
          }
          prof.distance = dist;
          filtered.add(prof);
        }

        filtered.sort(
          (a, b) => (a.distance ?? 0.0).compareTo(b.distance ?? 0.0),
        );

        if (filtered.isNotEmpty) {
          nearbyProfessionals.value = filtered;
          selectedProfessional.value = filtered.first;
          _adjustMapCamera(latitude, longitude, filtered.first);
          if (pageController.hasClients) {
            try {
              pageController.jumpToPage(0);
            } catch (_) {}
          }
          log('✅ Loaded ${filtered.length} professionals from POST /nearby');
        } else {
          log('⚠️ No professionals from POST /nearby. Checking fallback...');
          await _fetchFallbackProfessionals(latitude, longitude);
        }
      } else {
        log(
          '❌ Failed to fetch nearby professionals, trying fallback: ${response.errorMessage}',
        );
        await _fetchFallbackProfessionals(latitude, longitude);
      }
    } catch (e) {
      log('❌ Unexpected error fetching nearby professionals: $e');
      await _fetchFallbackProfessionals(latitude, longitude);
    } finally {
      isFetchingNearby.value = false;
    }
  }

  Future<void> _fetchFallbackProfessionals(
    double userLat,
    double userLng,
  ) async {
    try {
      log('📡 Fetching all verified professionals via GET /professionals');
      final response = await _networkCaller.getRequest(
        url: '${Urls.baseUrl}${Urls.professionals}',
      );

      if (response.isSuccess && response.responseData != null) {
        final serviceResponse = ClientServiceModel.fromJson(
          response.responseData!,
        );
        final list = serviceResponse.data ?? [];

        List<NearbyProfessionalData> fallbackList = [];
        for (var item in list) {
          double? pLat = item.user?.location?.latitude;
          double? pLng = item.user?.location?.longitude;
          String? pAddress = item.user?.location?.address;
          String? pCity = item.user?.location?.city;
          String? pState = item.user?.location?.state;
          String? pCountry = item.user?.location?.country;

          // If location is missing from GET /professionals, fetch user details via GET /users/:userId (using cache if available)
          if ((pLat == null ||
                  pLng == null ||
                  (pLat == 0.0 && pLng == 0.0) ||
                  pAddress == null) &&
              item.userId != null &&
              item.userId!.isNotEmpty) {
            try {
              Map<String, dynamic>? userData = _userLocationCache[item.userId!];
              if (userData == null) {
                final userRes = await _networkCaller.getRequest(
                  url: '${Urls.baseUrl}/users/${item.userId}',
                );
                if (userRes.isSuccess && userRes.responseData != null) {
                  final data = userRes.responseData!['data'];
                  if (data is Map<String, dynamic>) {
                    userData = data;
                    _userLocationCache[item.userId!] = data;
                  }
                }
              }

              if (userData != null &&
                  userData['location'] is Map<String, dynamic>) {
                final locData = userData['location'] as Map<String, dynamic>;
                pAddress = locData['address']?.toString() ?? pAddress;
                pCity = locData['city']?.toString() ?? pCity;
                pState = locData['state']?.toString() ?? pState;
                pCountry = locData['country']?.toString() ?? pCountry;
                if (locData['latitude'] != null) {
                  pLat = double.tryParse(locData['latitude'].toString());
                }
                if (locData['longitude'] != null) {
                  pLng = double.tryParse(locData['longitude'].toString());
                }
              }
            } catch (e) {
              log('Error fetching user location for ${item.userId}: $e');
            }
          }

          // If coordinates are still null but address is available, try geocoding
          if ((pLat == null || pLng == null || (pLat == 0.0 && pLng == 0.0)) &&
              pAddress != null &&
              pAddress.trim().isNotEmpty) {
            try {
              final geocoded = await LocationHelper.geocodeAddress(
                pAddress.trim(),
              );
              if (geocoded['latitude'] != null &&
                  geocoded['longitude'] != null) {
                pLat = geocoded['latitude'];
                pLng = geocoded['longitude'];
                pCity ??= geocoded['city'];
                pState ??= geocoded['state'];
                pCountry ??= geocoded['country'];
              }
            } catch (e) {
              log('Geocoding error for address "$pAddress": $e');
            }
          }

          if (pLat == null || pLng == null || (pLat == 0.0 && pLng == 0.0)) {
            // Cannot place professional without coordinates
            continue;
          }

          double distance = 0.0;
          if (userLat != 0.0 && userLng != 0.0) {
            distance =
                Geolocator.distanceBetween(userLat, userLng, pLat, pLng) / 1000;
          }

          log(
            '📍 Professional "${item.user?.name}": Lat=$pLat, Lng=$pLng, Dist=${distance.toStringAsFixed(1)} km',
          );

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
                  address: pAddress,
                  city: pCity,
                  state: pState,
                  country: pCountry,
                ),
              ),
              distance: distance,
            ),
          );
        }

        fallbackList.sort(
          (a, b) => (a.distance ?? 0.0).compareTo(b.distance ?? 0.0),
        );

        nearbyProfessionals.value = fallbackList;
        if (fallbackList.isNotEmpty) {
          selectedProfessional.value = fallbackList.first;
          _adjustMapCamera(userLat, userLng, fallbackList.first);
          if (pageController.hasClients) {
            try {
              pageController.jumpToPage(0);
            } catch (_) {}
          }
        } else {
          selectedProfessional.value = null;
        }
        log(
          '✅ Loaded ${fallbackList.length} professionals with locations via fallback GET /professionals',
        );
      } else {
        nearbyProfessionals.value = [];
        selectedProfessional.value = null;
        log('❌ Fallback GET /professionals failed: ${response.errorMessage}');
      }
    } catch (e) {
      nearbyProfessionals.value = [];
      selectedProfessional.value = null;
      log('❌ Fallback error fetching professionals: $e');
    }
  }

  Future<void> onSearchQueryChanged(String query) async {
    final trimmed = query.trim();
    if (trimmed.length < 2) {
      searchSuggestions.clear();
      return;
    }

    try {
      isSearchingLocation.value = true;
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/search?q=${Uri.encodeComponent(trimmed)}&format=json&limit=5',
      );
      final response = await http
          .get(url, headers: {'User-Agent': 'FrankieUkaApp/1.0'})
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        searchSuggestions.value = data
            .map((item) {
              return LocationSuggestion.fromJson(item as Map<String, dynamic>);
            })
            .where((s) => s.latitude != 0.0 && s.longitude != 0.0)
            .toList();
      } else {
        await _fallbackGeocodingSuggestions(trimmed);
      }
    } catch (e) {
      log('Nominatim error, trying geocoding fallback: $e');
      await _fallbackGeocodingSuggestions(trimmed);
    } finally {
      isSearchingLocation.value = false;
    }
  }

  Future<void> _fallbackGeocodingSuggestions(String query) async {
    try {
      List<geocoding.Location> locations = await geocoding.locationFromAddress(
        query,
      );
      if (locations.isNotEmpty) {
        searchSuggestions.value = locations.take(3).map((loc) {
          return LocationSuggestion(
            displayName: query,
            latitude: loc.latitude,
            longitude: loc.longitude,
          );
        }).toList();
      } else {
        searchSuggestions.clear();
      }
    } catch (_) {
      searchSuggestions.clear();
    }
  }

  Future<void> selectLocationSuggestion(LocationSuggestion suggestion) async {
    log(
      '📍 Selected location: ${suggestion.displayName} (${suggestion.latitude}, ${suggestion.longitude})',
    );
    final point = LatLng(suggestion.latitude, suggestion.longitude);
    _useChosenLocation(point);

    searchSuggestions.clear();
    searchController.text = suggestion.displayName;
    currentAddress.value = suggestion.displayName;

    userPosition.value = point;
    selectedProfessional.value = null;

    moveMap(point);

    await fetchNearbyProfessionals(point.latitude, point.longitude);
  }

  Future<void> submitSearch(String query) async {
    if (searchSuggestions.isNotEmpty) {
      await selectLocationSuggestion(searchSuggestions.first);
      return;
    }
    await searchLocation(query);
  }

  void clearSearch() {
    searchController.clear();
    searchSuggestions.clear();
  }

  Future<void> searchLocation(String query) async {
    if (query.isEmpty) return;
    try {
      searchSuggestions.clear();
      isSearchingLocation.value = true;
      List<geocoding.Location> locations = await geocoding.locationFromAddress(
        query,
      );
      if (locations.isNotEmpty) {
        final point = LatLng(locations[0].latitude, locations[0].longitude);
        _useChosenLocation(point);
        userPosition.value = point;
        currentAddress.value = query;
        selectedProfessional.value = null;
        updateAddressFromCoordinates(point.latitude, point.longitude);
        moveMap(point);
        await fetchNearbyProfessionals(point.latitude, point.longitude);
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
    } finally {
      isSearchingLocation.value = false;
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    pageController.dispose();
    super.onClose();
  }
}
