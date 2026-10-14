import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:lavishly/app/modules/client/home/controllers/home_controller.dart';
import 'package:lavishly/app/routes/app_pages.dart';
import 'package:lavishly/core/constants/api_fields.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import 'package:lavishly/core/services/api_services/shared_preferences_helper.dart';
import 'package:lavishly/core/utils/utils.dart';
import 'package:lavishly/core/utils/location_helper.dart';
import '../../near_by/model/location_suggestion.dart';

class ProfileController extends GetxController {
  //final ThemeService _themeService = ThemeService();
  final NetworkCaller _networkCaller = NetworkCaller();
  late final HomeController homeController;

  final RxBool isLoggingOut = false.obs;
  final RxBool isLoading = false.obs;

  // Edit profile controllers
  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController dobController;
  late TextEditingController genderController;
  late TextEditingController addressController;
  late TextEditingController emailController;
  final Rx<File?> selectedImage = Rx<File?>(null);

  final RxDouble latitude = 0.0.obs;
  final RxDouble longitude = 0.0.obs;
  final RxBool isDetectingLocation = false.obs;
  final RxList<LocationSuggestion> locationSuggestions = <LocationSuggestion>[].obs;

  String _formatDobFromBackend(String? backendDob) {
    if (backendDob == null || backendDob.isEmpty) return '';
    try {
      DateTime parsedDate = DateTime.parse(backendDob);
      String day = parsedDate.day.toString().padLeft(2, '0');
      String month = parsedDate.month.toString().padLeft(2, '0');
      String year = parsedDate.year.toString();
      return "$day/$month/$year";
    } catch (e) {
      return backendDob;
    }
  }

  @override
  void onInit() {
    super.onInit();
    homeController = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController());
    final client = homeController.clientData.value?.data;
    nameController = TextEditingController(text: client?.name ?? '');
    phoneController = TextEditingController(text: client?.phone ?? '');

    String initialDob = '';
    if (client?.dateOfBirth != null) {
      initialDob = _formatDobFromBackend(client!.dateOfBirth!);
    }
    dobController = TextEditingController(text: initialDob);
    genderController = TextEditingController(text: client?.gender ?? '');
    addressController = TextEditingController(
      text: client?.location?.address ?? '',
    );
    emailController = TextEditingController(text: client?.email ?? '');

    if (client?.location?.latitude != null) {
      latitude.value = client!.location!.latitude!;
    }
    if (client?.location?.longitude != null) {
      longitude.value = client!.location!.longitude!;
    }
  }

  Future<void> onAddressChanged(String query) async {
    final trimmed = query.trim();
    if (trimmed.length < 2) {
      locationSuggestions.clear();
      return;
    }
    try {
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/search?q=${Uri.encodeComponent(trimmed)}&format=json&limit=4',
      );
      final response = await http
          .get(url, headers: {'User-Agent': 'FrankieUkaApp/1.0'})
          .timeout(const Duration(seconds: 4));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        locationSuggestions.value = data.map((item) {
          return LocationSuggestion.fromJson(item);
        }).toList();
      }
    } catch (_) {
      locationSuggestions.clear();
    }
  }

  void selectLocationSuggestion(LocationSuggestion suggestion) {
    addressController.text = suggestion.displayName;
    latitude.value = suggestion.latitude;
    longitude.value = suggestion.longitude;
    locationSuggestions.clear();
  }

  Future<void> fetchCurrentLocation() async {
    isDetectingLocation.value = true;
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Utils.showErrorSnackBar(
          title: 'Location Service',
          message: 'Please enable location services on your device.',
        );
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Utils.showErrorSnackBar(
            title: 'Permission Denied',
            message: 'Location permissions are denied.',
          );
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Utils.showErrorSnackBar(
          title: 'Permission Denied',
          message: 'Location permissions are permanently denied. Please enable them in settings.',
        );
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );

      latitude.value = position.latitude;
      longitude.value = position.longitude;

      try {
        final placemarks = await geocoding.placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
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
              place.subLocality!.trim().isNotEmpty) {
            parts.add(place.subLocality!.trim());
          }
          if (place.locality != null && place.locality!.trim().isNotEmpty) {
            parts.add(place.locality!.trim());
          }
          addressController.text = parts.join(', ');
        }
      } catch (_) {}
    } catch (e) {
      log('Error getting current location: $e');
    } finally {
      isDetectingLocation.value = false;
    }
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  Future<void> updateProfile() async {
    if (isLoading.value) return;

    final userId = homeController.clientData.value?.data?.id;
    debugPrint("Updating profile for User ID: $userId");

    isLoading.value = true;
    try {
      String? profileImageUrl;

      // 1. Upload image if selected
      if (selectedImage.value != null) {
        debugPrint("===== UPLOADING PROFILE IMAGE =====");
        final response = await _networkCaller.multipartRequest(
          url: '${Urls.baseUrl}${Urls.uploadImage}',
          filePath: selectedImage.value!.path,
          fieldName: ApiFields.file,
        );

        if (response.isSuccess && response.responseData != null) {
          final responseData = response.responseData!;
          debugPrint("RAW UPLOAD RESPONSE: $responseData");

          // Comprehensive extraction strategy
          final data = responseData['data'];
          if (data is String) {
            profileImageUrl = data;
          } else if (data is Map) {
            profileImageUrl =
                (data['profileImage'] ??
                        data['url'] ??
                        data['mediaUrl'] ??
                        data['imageUrl'] ??
                        data['path'] ??
                        data['image'])
                    ?.toString();
          }

          // fallback to root level keys if still null
          profileImageUrl ??=
              (responseData['profileImage'] ??
                      responseData['url'] ??
                      responseData['data'] ??
                      responseData['imageUrl'] ??
                      responseData['path'] ??
                      responseData['image'])
                  ?.toString();

          debugPrint("✅ Extracted image URL: $profileImageUrl");
        } else {
          Utils.showErrorSnackBar(
            title: 'Upload Failed',
            message: response.errorMessage,
          );
          isLoading.value = false;
          return;
        }
      }

      // Format date of birth to YYYY-MM-DD for Backend
      String formattedDob = dobController.text;
      if (formattedDob.isNotEmpty && formattedDob.contains('/')) {
        try {
          List<String> parts = formattedDob.split('/');
          if (parts.length == 3) {
            formattedDob = "${parts[2]}-${parts[1]}-${parts[0]}";
          }
        } catch (e) {
          debugPrint('DOB format error: $e');
        }
      }

      Map<String, dynamic> locationData;
      final textAddress = addressController.text.trim();
      if (textAddress.isNotEmpty) {
        // Automatically geocode address to get real latitude and longitude
        final geocoded = await LocationHelper.geocodeAddress(textAddress);
        final finalLat = geocoded['latitude'] ?? (latitude.value != 0.0 ? latitude.value : 0.0);
        final finalLng = geocoded['longitude'] ?? (longitude.value != 0.0 ? longitude.value : 0.0);

        locationData = {
          "address": textAddress,
          "latitude": finalLat,
          "longitude": finalLng,
          "city": geocoded['city'] ?? " ",
          "state": geocoded['state'] ?? " ",
          "country": geocoded['country'] ?? " ",
        };
      } else {
        locationData = {
          "latitude": null,
          "longitude": null,
          "address": "",
          "city": null,
          "state": null,
          "country": null,
        };
      }

      // 2. Put user data
      final Map<String, dynamic> body = {
        if (nameController.text.isNotEmpty) ApiFields.name: nameController.text,
        if (phoneController.text.isNotEmpty)
          ApiFields.phone: phoneController.text,
        if (formattedDob.isNotEmpty) ApiFields.dateOfBirth: formattedDob,
        if (genderController.text.isNotEmpty)
          ApiFields.gender: genderController.text,
        ApiFields.location: locationData,
        if (profileImageUrl != null) ApiFields.image: profileImageUrl,
      };

      debugPrint("===== PUTTING USER: $userId =====");
      debugPrint("Body: ${jsonEncode(body)}");

      final updateResponse = await _networkCaller.putRequest(
        url: '${Urls.baseUrl}${Urls.updateProfile}',
        body: body,
      );

      if (updateResponse.isSuccess) {
        Get.back();
        Utils.showSuccessSnackBar(
          title: 'Success',
          message: 'Profile updated successfully',
        );
        // Refresh home data
        await homeController.clientMyProfile();
      } else {
        Utils.showErrorSnackBar(
          title: 'Update Failed',
          message: updateResponse.errorMessage,
        );
      }
    } catch (e) {
      debugPrint('❌ Error in updateProfile: $e');
      Utils.showErrorSnackBar(title: 'Error', message: 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> changePassword(String oldPassword, String newPassword) async {
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      final body = {
        "oldPassword": oldPassword.trim(),
        "newPassword": newPassword.trim(),
      };

      debugPrint("===== CHANGING PASSWORD =====");
      final response = await _networkCaller.putRequest(
        url: '${Urls.baseUrl}${Urls.changePass}',
        body: body,
      );

      if (response.isSuccess) {
        Get.back();
        Utils.showSuccessSnackBar(
          title: 'Success',
          message: 'Password changed successfully',
        );
      } else {
        Utils.showErrorSnackBar(title: 'Error', message: response.errorMessage);
      }
    } catch (e) {
      debugPrint('❌ Error in changePassword: $e');
      Utils.showErrorSnackBar(title: 'Error', message: 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    dobController.dispose();
    genderController.dispose();
    addressController.dispose();
    emailController.dispose();
    super.onClose();
  }

  var notificationsEnabled = true.obs;
  //late var isDarkMode = _themeService.isDarkMode.obs;

  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;
  }

  Future<void> deleteAccount() async {
    if (isLoading.value) return;

    isLoading.value = true;
    try {
      String? userId = homeController.clientData.value?.data?.id;
      if (userId == null || userId.isEmpty) {
        await homeController.clientMyProfile();
        userId = homeController.clientData.value?.data?.id;
      }

      if (userId == null || userId.isEmpty) {
        Utils.showErrorSnackBar(
          title: 'Error',
          message: 'Failed to retrieve User ID.',
        );
        return;
      }

      final url = '${Urls.baseUrl}${Urls.deleteAccount}'.replaceAll(
        'userID',
        userId,
      );
      debugPrint('🚨 [DELETE ACCOUNT] URL: $url');

      final response = await _networkCaller.deleteRequest(url: url);

      if (response.isSuccess) {
        Utils.showSuccessSnackBar(
          title: 'Success',
          message: 'Account deleted successfully.',
        );
        await logout();
      } else {
        Utils.showErrorSnackBar(
          title: 'Error',
          message: response.errorMessage.isNotEmpty
              ? response.errorMessage
              : 'Failed to delete account.',
        );
      }
    } catch (e) {
      Utils.showErrorSnackBar(
        title: 'Error',
        message: 'An unexpected error occurred: ${e.toString()}',
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Logout method - Deletes token and navigates to sign in
  Future<void> logout() async {
    try {
      isLoggingOut.value = true;
      await SharedPreferencesHelper.logout();
      Get.offAllNamed(Routes.SIGN_IN);
      Utils.showInfoSnackBar(
        title: 'Logged Out',
        message: 'You have been successfully logged out',
      );
    } catch (e) {
      Utils.showErrorSnackBar(
        title: 'Error',
        message: 'Failed to logout. Please try again.',
      );
    } finally {
      isLoggingOut.value = false;
    }
  }
}
