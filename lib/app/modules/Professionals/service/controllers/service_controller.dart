import 'package:flutter/material.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

class ServiceController extends GetxController {
  // API Service
  final NetworkCaller _networkCaller = NetworkCaller();

  // Loading state
  final isCreatingService = false.obs;

  // Dummy data for service toggles (will be replaced with real data)
  final isActive1 = true.obs;
  final isActive2 = true.obs;
  final isActive3 = true.obs;

  /// Create a new service
  ///
  /// Request body format:
  /// {
  ///   "title": "Hair Styling & Blow Dry",
  ///   "description": "Professional Hair styling for any occasion",
  ///   "durationInMinutes": 40,
  ///   "service_locations": ["MY_STUDIO", "CLIENT_LOCATION"],
  ///   "category": "HAIRCUT",
  ///   "price": 40
  /// }
  Future<void> createService({
    required String title,
    required String description,
    required int durationInMinutes,
    required List<String> serviceLocations,
    required String category,
    required double price,
  }) async {
    if (isCreatingService.value) return; // Prevent double tap

    isCreatingService.value = true;

    try {
      // Prepare request body
      final requestBody = {
        "title": title,
        "description": description,
        "durationInMinutes": durationInMinutes,
        "service_locations": serviceLocations,
        "category": category,
        "price": price,
      };

      debugPrint('📤 Creating service with data: $requestBody');

      // Call API
      final response = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.services}',
        body: requestBody,
      );

      debugPrint('✅ Service Response: ${response.responseData}');

      // Handle successful response
      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;
        if (responseData['success'] == true) {
          Get.snackbar(
            'Success',
            'Service created successfully!',
            backgroundColor: Colors.green.withOpacity(0.8),
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            duration: const Duration(seconds: 2),
          );

          // TODO: Refresh services list
          // fetchServices();
        } else {
          Get.snackbar(
            'Error',
            responseData['message'] ?? 'Failed to create service',
            backgroundColor: Colors.red.withOpacity(0.8),
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
          );
        }
      } else {
        Get.snackbar(
          'Error',
          response.errorMessage,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e, s) {
      debugPrint('❌ Unexpected error: $e\nStacktrace: $s');
      Get.snackbar(
        'Error',
        'Something went wrong. Please try again.',
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    } finally {
      isCreatingService.value = false;
    }
  }
}
