import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:frankieuka/core/services/api_services/shared_preferences_helper.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as lat_lng;
import 'package:image_picker/image_picker.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/api_services/network_caller.dart';
import '../../../../core/urls/urls.dart';
import '../../../../core/constants/api_fields.dart';
import '../../../routes/app_pages.dart';

class ProfileSetupController extends GetxController {
  /// ============================
  /// Common UI controllers
  /// ============================
  final RxBool isPasswordVisible = false.obs;
  final RxBool isConfirmPasswordVisible = false.obs;
  final RxBool isChecked = false.obs;

  final RxString userRole = 'CLIENT'.obs;

  final RxString selectedGender = 'Select gender'.obs;
  final List<String> genders = ['Select gender', 'Male', 'Female'];

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Text controllers
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController dateOfBirthController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  /// ============================
  /// Location-related (merged from LocationController)
  /// ============================
  final TextEditingController addressController = TextEditingController();

  final RxDouble latitude = 0.0.obs;
  final RxDouble longitude = 0.0.obs;
  final Rx<lat_lng.LatLng?> selectedLatLng = Rx<lat_lng.LatLng?>(null);
  final RxString address = ''.obs;
  final RxString city = ''.obs;
  final RxString state = ''.obs;
  final RxString country = ''.obs;

  final RxBool isLocationLoading = false.obs;

  /// STEP 1: Convert address text to LatLng
  Future<void> searchAddressOnMap() async {
    final query = addressController.text.trim();
    if (query.isEmpty) {
      Get.snackbar('Address required', 'Please enter house/road/area');
      return;
    }

    isLocationLoading.value = true;
    try {
      final locations = await locationFromAddress(query);
      if (locations.isEmpty) {
        Get.snackbar('Not found', 'Unable to find this address');
        return;
      }

      final location = locations.first;
      selectedLatLng.value = lat_lng.LatLng(
        location.latitude,
        location.longitude,
      );

      // Update the fields used for API
      latitude.value = location.latitude;
      longitude.value = location.longitude;

      /// STEP 2: Reverse geocode for city/state/country
      await _getAddressDetails(latitude.value, longitude.value);
    } catch (e) {
      Get.snackbar('Error', 'Failed to locate address');
    } finally {
      isLocationLoading.value = false;
    }
  }

  /// Get Current Live Location
  Future<void> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Get.snackbar(
        'Location Service',
        'Location services are disabled. Please enable them.',
        backgroundColor: AppColors.primaryColor,
        colorText: AppColors.white,
      );
      return;
    }

    // Check for permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Get.snackbar(
          'Permission Denied',
          'Location permissions are denied.',
          backgroundColor: AppColors.primaryColor,
          colorText: AppColors.white,
        );
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar(
        'Permission Denied',
        'Location permissions are permanently denied. Please enable them from settings.',
        backgroundColor: AppColors.primaryColor,
        colorText: AppColors.white,
      );
      return;
    }

    isLocationLoading.value = true;
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      latitude.value = position.latitude;
      longitude.value = position.longitude;

      // Reverse geocode to get the address and update controller
      await _getLiveAddressDetails(position.latitude, position.longitude);
    } catch (e) {
      log('Error getting live location: $e');
      Get.snackbar(
        'Error',
        'Failed to get current location.',
        backgroundColor: AppColors.primaryColor,
        colorText: AppColors.white,
      );
    } finally {
      isLocationLoading.value = false;
    }
  }

  /// Reverse Geocoding for live location
  Future<void> _getLiveAddressDetails(double lat, double lng) async {
    try {
      final placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;

        String formattedAddress = [
          if (place.street != null && place.street!.isNotEmpty) place.street,
          if (place.subLocality != null && place.subLocality!.isNotEmpty)
            place.subLocality,
          if (place.locality != null && place.locality!.isNotEmpty)
            place.locality,
          if (place.postalCode != null && place.postalCode!.isNotEmpty)
            place.postalCode,
          if (place.country != null && place.country!.isNotEmpty) place.country,
        ].join(', ');

        addressController.text = formattedAddress;
        address.value = formattedAddress;
        city.value = place.locality ?? '';
        state.value = place.administrativeArea ?? '';
        country.value = place.country ?? '';

        log('✅ Live Address: $formattedAddress');
      }
    } catch (e) {
      log('Reverse geocoding error: $e');
    }
  }

  /// Reverse Geocoding
  Future<void> _getAddressDetails(double latitude, double longitude) async {
    try {
      final placemarks = await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;

        address.value = addressController.text.trim();
        city.value = place.locality ?? '';
        state.value = place.administrativeArea ?? '';
        country.value = place.country ?? '';
      }
    } catch (e) {
      log('Reverse geocoding error: $e');
    }
  }

  // ============================
  // Image picker
  // ============================
  final ImagePicker _picker = ImagePicker();
  Rx<File?> selectedImage = Rx<File?>(null);

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  // ============================
  // Professional-only fields
  // ============================
  final RxList<String> specializations = <String>[].obs;
  final RxList<String> workingDays = <String>[].obs;
  final TextEditingController startTimeController = TextEditingController();
  final TextEditingController endTimeController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();

  final RxList<String> mediaUrls = <String>[].obs;

  // ============================
  // API-related
  // ============================
  final NetworkCaller _networkCaller = NetworkCaller();

  final isLoading = false.obs;

  // // Location fields that will be sent to the API
  // double? latitude;
  // double? longitude;
  // // String? address;
  // // String? city;
  // // String? state;
  // // String? country;

  String? profileImage;

  // ============================
  // FILE UPLOAD HELPER
  // ============================
  bool isValidImage(File file) {
    final sizeInMB = file.lengthSync() / (1024 * 1024);
    final ext = file.path.split('.').last.toLowerCase();
    return sizeInMB <= 5 && ['jpg', 'jpeg', 'png', 'webp'].contains(ext);
  }

  Future<String?> _uploadSingleFile(File file) async {
    if (!isValidImage(file)) {
      debugPrint("❌ Invalid image: ${file.path}");
      return null;
    }

    try {
      log("===== UPLOADING PROFILE IMAGE: ${file.path.split('/').last} =====");

      final response = await _networkCaller.multipartRequest(
        url: '${Urls.baseUrl}${Urls.uploadImage}',
        filePath: file.path,
        fieldName: ApiFields.file,
      );

      log("===== UPLOAD RESPONSE =====\n${jsonEncode(response.responseData)}");

      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;
        if (responseData['success'] == true) {
          final data = responseData['data'];

          if (data is String) return data;

          if (data is Map) {
            // Check common URL keys nested in 'data'
            final url =
                (data['profileImage'] ??
                        data['mediaUrl'] ??
                        data['imageUrl'] ??
                        data['url'] ??
                        data['image'] ??
                        data['data'] ??
                        data['path'])
                    ?.toString();

            if (url != null) return url;
          }

          // Check top level for the same keys
          final topLevelUrl =
              (responseData['profileImage'] ??
                      responseData['mediaUrl'] ??
                      responseData['imageUrl'] ??
                      responseData['url'] ??
                      responseData['image'] ??
                      responseData['path'])
                  ?.toString();
          if (topLevelUrl != null) return topLevelUrl;

          log('❌ Upload success but NO URL found in: $responseData');
        } else {
          log('❌ Upload server side error: ${responseData['message']}');
        }
      } else {
        log('❌ Upload network/request error: ${response.errorMessage}');
      }
      return null;
    } catch (e) {
      if (kDebugMode) {
        log('File upload error: $e');
      }
      return null;
    }
  }

  // ============================
  // SUBMIT PROFILE API CALL
  // ============================
  Future<void> submitProfile() async {
    if (isLoading.value) return;

    isLoading.value = true;

    try {
      // Convert DD/MM/YYYY to YYYY-MM-DD
      String formattedDOB = "";
      final dobText = dateOfBirthController.text.trim();
      if (dobText.contains('/')) {
        final parts = dobText.split('/');
        if (parts.length == 3) {
          formattedDOB = "${parts[2]}-${parts[1]}-${parts[0]}";
        }
      }

      // 1. Upload profile image if selected
      String? profileImageUrl;
      if (selectedImage.value != null) {
        profileImageUrl = await _uploadSingleFile(selectedImage.value!);
        if (profileImageUrl == null) {
          Get.snackbar(
            'Upload Failed',
            'Failed to upload profile image. Please try again.',
            colorText: AppColors.white,
            backgroundColor: AppColors.primaryColor,
          );
          log(
            'Profile image upload failed for file: ${selectedImage.value!.path}',
          );
          isLoading.value = false;
          return;
        }
        log('✅ Profile image uploaded successfully. URL: $profileImageUrl');
      }

      final Map<String, dynamic> requestBody = {
        ApiFields.name: fullNameController.text.trim(),
        ApiFields.phone: phoneController.text.trim(),
        ApiFields.dateOfBirth: formattedDOB,
        ApiFields.gender: selectedGender.value,
        ApiFields.location: {ApiFields.address: addressController.text.trim()},
        ApiFields.password: passwordController.text.trim(),
        ApiFields.image: profileImageUrl, // Correctly assigning the URL here
        ApiFields.startTime: startTimeController.text.trim().isEmpty
            ? "10:00 AM"
            : startTimeController.text,
        ApiFields.endTime: endTimeController.text.trim().isEmpty
            ? "11:00 PM"
            : endTimeController.text,
        ApiFields.bio: bioController.text.trim(),
        ApiFields.experience:
            int.tryParse(experienceController.text.trim()) ?? 0,
      };

      log(
        "\n\n===== PROFILE SETUP REQUEST (FINAL) =====\n${jsonEncode(requestBody)}",
      );

      final response = await _networkCaller.putRequest(
        url: '${Urls.baseUrl}${Urls.updateProfile}',
        body: requestBody,
      );

      log(
        "\n\n===== PROFILE SETUP RESPONSE =====\n${jsonEncode(response.responseData)}",
      );

      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;
        if (responseData['success'] == true) {
          Get.snackbar(
            'Success',
            responseData['message'] ?? 'Profile updated successfully',
            colorText: AppColors.white,
          );
          log('Profile setup successful: ${response.responseData}');

          log('Profile setup successful: ${response.responseData}');
          if (userRole.value == 'CLIENT') {
            Get.offAllNamed(Routes.CARD_ADD);
          } else {
            Get.toNamed(Routes.EXPERTISE);
          }
        } else {
          Get.snackbar(
            'Error',
            responseData['message'] ?? 'Something went wrong',
            colorText: AppColors.white,
          );
          log(
            'Profile setup failed: ${responseData['message'] ?? 'Unknown error'}',
          );
        }
      } else {
        Get.snackbar(
          'Error',
          response.errorMessage,
          colorText: AppColors.white,
        );
        log('Profile setup failed: ${response.errorMessage}');
      }
    } catch (e, s) {
      log('Unexpected error: $e\n$s');
      Get.snackbar(
        'Error',
        'Something went wrong. Please try again later',
        colorText: AppColors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// ============================
  /// UI helpers
  /// ============================
  void toggleCheckbox() => isChecked.value = !isChecked.value;

  void togglePasswordVisibility() => isPasswordVisible.toggle();

  void toggleConfirmPasswordVisibility() => isConfirmPasswordVisible.toggle();

  @override
  void onInit() {
    super.onInit();
    _initRole();
  }

  Future<void> _initRole() async {
    final token = await SharedPreferencesHelper.getAccessToken();
    if (token != null) {
      final decodedRole = SharedPreferencesHelper.decodeTokenRole(token);
      if (decodedRole != null) {
        userRole.value = decodedRole.toUpperCase();
        log(
          '👤 ProfileSetupController: Role detected from token: ${userRole.value}',
        );
      }
    }
  }

  @override
  void onClose() {
    fullNameController.dispose();
    phoneController.dispose();
    dateOfBirthController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    addressController.dispose();

    startTimeController.dispose();
    endTimeController.dispose();
    bioController.dispose();
    experienceController.dispose();

    super.onClose();
  }
}
