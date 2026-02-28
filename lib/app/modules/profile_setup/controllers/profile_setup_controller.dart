import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:frankieuka/app/modules/auth/sign_up/controllers/sign_up_controller.dart';
import 'package:frankieuka/app/modules/profile_setup/views/professional/expertise.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio_lib;
import 'package:google_maps_flutter/google_maps_flutter.dart' as lat_lng;
import 'package:image_picker/image_picker.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/api_services/api_exception.dart';
import '../../../../core/services/api_services/api_service.dart';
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

  final RxString selectedGender = 'Select gender'.obs;
  final List<String> genders = ['Select gender', 'Male', 'Female'];

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Text controllers
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController dateOfBirthController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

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

  final RxBool isLocationLoading = false.obs; // separate from general isLoading if you prefer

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
      selectedLatLng.value = lat_lng.LatLng(location.latitude, location.longitude);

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
      debugPrint('Reverse geocoding error: $e');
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
  final signUpController = Get.find<SignUpController>();
  final ApiService _apiService = ApiService();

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
      final response = await _apiService.retry(() async {
        final formData = dio_lib.FormData.fromMap({
          ApiFields.file: await dio_lib.MultipartFile.fromFile(
            file.path,
            filename: file.path.split('/').last,
          ),
        });
        return await _apiService.post<Map<String, dynamic>>(
          path: Urls.uploadImage,
          data: formData,
        );
      });

      if (response?['success'] == true) {
        final data = response?['data'];
        if (data is String) return data;
        if (data is Map) {
          return (data['imageUrl'] ?? data['url'] ?? data['data'] ?? data['image'])?.toString();
        }
      }
      return null;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('File upload error: $e');
      }
      return null;
    }
  }

  Future<List<String>> _uploadFiles(List<File> files) async {
    if (files.isEmpty) return [];
    List<String> uploadedUrls = [];
    for (var file in files) {
      final url = await _uploadSingleFile(file);
      if (url != null) uploadedUrls.add(url);
    }
    return uploadedUrls;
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
          Get.snackbar('Upload Failed', 'Failed to upload profile image. Please try again.',
              colorText: AppColors.white, backgroundColor: AppColors.primaryColor);
          isLoading.value = false;
          return;
        }
      }

      final Map<String, dynamic> requestBody = {
        ApiFields.name: fullNameController.text.trim(),
        ApiFields.phone: phoneController.text.trim(),
        ApiFields.dateOfBirth: formattedDOB,
        ApiFields.gender: selectedGender.value,
        ApiFields.location: {
          ApiFields.address: addressController.text.trim(),
        },
        ApiFields.password: passwordController.text.trim(),
        ApiFields.image: profileImageUrl,
        ApiFields.startTime: startTimeController.text.trim().isEmpty ? "10:00 AM" : startTimeController.text,
        ApiFields.endTime: endTimeController.text.trim().isEmpty ? "11:00 PM" : endTimeController.text,
        ApiFields.bio: bioController.text.trim(),
        ApiFields.experience: int.tryParse(experienceController.text.trim()) ?? 0,
      };

      print("\n\n===== PROFILE SETUP REQUEST =====\n${jsonEncode(requestBody)}");

      final response = await _apiService.put<Map<String, dynamic>>(
        path: Urls.updateProfile,
        data: requestBody,
      );

      print("\n\n===== PROFILE SETUP RESPONSE =====\n${jsonEncode(response)}");

      if (response?['success'] == true) {
        Get.snackbar(
          'Success',
          response?['message'] ?? 'Profile updated successfully',
          colorText: AppColors.white,
        );
        
        final userRole = signUpController.userRole;
        if (userRole == 'CLIENT') {
          Get.offAllNamed(Routes.PARENT_SCREEN);
        } else {
          Get.to(() => ExpertiseView());
        }
      } else {
        Get.snackbar(
          'Error',
          response?['message'] ?? 'Something went wrong',
          colorText: AppColors.white,
        );
      }
    } on ApiException catch (e) {
      print('API Error: ${e.message} | Data: ${e.data}');
      Get.snackbar('Error', e.message, colorText: AppColors.white);
    } catch (e, s) {
      print('Unexpected error: $e\n$s');
      Get.snackbar('Error', 'Something went wrong. Please try again later',
          colorText: AppColors.white);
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
  void onClose() {
    fullNameController.dispose();
    phoneController.dispose();
    dateOfBirthController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    addressController.dispose(); // from location part

    startTimeController.dispose();
    endTimeController.dispose();
    bioController.dispose();
    experienceController.dispose();

    super.onClose();
  }
}