import 'package:flutter/material.dart';
import 'package:frankieuka/core/services/api_services/api_exception.dart';
import 'package:frankieuka/core/services/api_services/api_service.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

class ServiceController extends GetxController {
  // API Service
  final ApiService _apiService = ApiService();
  
  // Loading state
  final isCreatingService = false.obs;
  
  // Dummy data for service toggles (will be replaced with real data)
  final isActive1 = true.obs;
  final isActive2 = true.obs;
  final isActive3 = true.obs;

  @override
  void onInit() {
    super.onInit();
    // TODO: Fetch services from API
  }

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
      final response = await _apiService.post<Map<String, dynamic>>(
        path: Urls.services,
        data: requestBody,
      );

      debugPrint('✅ Service created successfully: $response');

      // Handle successful response
      if (response != null && response['success'] == true) {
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
          response?['message'] ?? 'Failed to create service',
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
      }
    } on ApiException catch (e) {
      debugPrint('❌ API Exception: ${e.message} | Status: ${e.statusCode}');

      String errorMsg = 'Failed to create service';

      if (e.data is Map<String, dynamic>) {
        final data = e.data as Map<String, dynamic>;

        // Handle Laravel-style validation errors
        if (data.containsKey('errors') && data['errors'] is Map) {
          final errors = data["errors"] as Map<String, dynamic>;
          errorMsg = errors.values.first is List
              ? (errors.values.first as List).first.toString()
              : errors.values.first.toString();
        }
        // Fallback to message field
        else if (data['message'] != null) {
          errorMsg = data['message'].toString();
        } else {
          errorMsg = e.message;
        }
      }

      Get.snackbar(
        'Error',
        errorMsg,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 3),
      );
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

  @override
  void onClose() {
    super.onClose();
  }
}
