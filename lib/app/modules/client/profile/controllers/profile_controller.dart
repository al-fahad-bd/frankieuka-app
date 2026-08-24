import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:lavishly/app/modules/client/home/controllers/home_controller.dart';
import 'package:lavishly/app/routes/app_pages.dart';
import 'package:lavishly/core/constants/api_fields.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/services/api_services/shared_preferences_helper.dart';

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
          Get.snackbar('Upload Failed', response.errorMessage);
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

      final Map<String, dynamic> locationData = {
        "latitude": 0.0, // Mock fallback
        "longitude": 0.0, // Mock fallback
        "address": addressController.text.isNotEmpty
            ? addressController.text
            : " ",
        "city": " ",
        "state": " ",
        "country": " ",
      };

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
        Get.snackbar('Success', 'Profile updated successfully');
        // Refresh home data
        await homeController.clientMyProfile();
        Get.back();
      } else {
        Get.snackbar('Update Failed', updateResponse.errorMessage);
      }
    } catch (e) {
      debugPrint('❌ Error in updateProfile: $e');
      Get.snackbar('Error', 'Something went wrong');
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
        Get.snackbar('Success', 'Password changed successfully');
        Get.back();
      } else {
        Get.snackbar('Error', response.errorMessage);
      }
    } catch (e) {
      debugPrint('❌ Error in changePassword: $e');
      Get.snackbar('Error', 'Something went wrong');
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
        Get.snackbar(
          'Error',
          'Failed to retrieve User ID.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      final url =
          '${Urls.baseUrl}${Urls.deleteAccount}'.replaceAll('userID', userId);
      debugPrint('🚨 [DELETE ACCOUNT] URL: $url');

      final response = await _networkCaller.deleteRequest(
        url: url,
      );

      if (response.isSuccess) {
        Get.snackbar(
          'Success',
          'Account deleted successfully.',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        await logout();
      } else {
        Get.snackbar(
          'Error',
          response.errorMessage.isNotEmpty
              ? response.errorMessage
              : 'Failed to delete account.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An unexpected error occurred: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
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
      Get.snackbar(
        'Logged Out',
        'You have been successfully logged out',
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 2),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to logout. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoggingOut.value = false;
    }
  }
}
