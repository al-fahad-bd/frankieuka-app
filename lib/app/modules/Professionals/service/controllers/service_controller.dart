import 'dart:developer';
import 'package:frankieuka/app/modules/Professionals/service/model/service_model.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

class ServiceController extends GetxController {
  // API Service
  final NetworkCaller _networkCaller = NetworkCaller();

  // State
  final RxList<ServiceData> servicesList = <ServiceData>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isProcessing = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchServices();
  }

  /// Fetch all services for the professional
  Future<void> fetchServices() async {
    isLoading.value = true;
    try {
      final response = await _networkCaller.getRequest(
        url: '${Urls.baseUrl}${Urls.getServices}',
      );

      if (response.isSuccess && response.responseData != null) {
        final serviceModel = ServiceModel.fromJson(response.responseData!);
        servicesList.value = serviceModel.data ?? [];
      } else {
        Get.snackbar('Error', response.errorMessage);
        log("Error fetching services: ${response.errorMessage}");
      }
    } catch (e) {
      log("Error fetching services: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// Create a new service
  Future<void> createService({
    required String title,
    required String description,
    required int durationInMinutes,
    required List<String> serviceLocations,
    required String category,
    required double price,
    required String currency,
  }) async {
    if (isProcessing.value) return;
    isProcessing.value = true;

    try {
      final requestBody = {
        "title": title,
        "description": description,
        "durationInMinutes": durationInMinutes,
        "service_locations": serviceLocations,
        "category": category,
        "price": price,
        "currency": currency.toLowerCase(),
      };

      final response = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.services}',
        body: requestBody,
      );

      if (response.isSuccess) {
        Get.snackbar('Success', 'Service created successfully!');
        log("Service created successfully!");
        fetchServices(); // Refresh list
      } else {
        Get.snackbar('Error', response.errorMessage);
        log("Error creating service: ${response.errorMessage}");
      }
    } catch (e) {
      log("Error creating service: $e");
    } finally {
      isProcessing.value = false;
    }
  }

  /// Update an existing service
  Future<void> updateService({
    required String id,
    required String title,
    required String description,
    required int durationInMinutes,
    required List<String> serviceLocations,
    required String category,
    required double price,
    required String currency,
  }) async {
    if (isProcessing.value) return;
    isProcessing.value = true;

    try {
      final requestBody = {
        "title": title,
        "description": description,
        "durationInMinutes": durationInMinutes,
        "service_locations": serviceLocations,
        "category": category,
        "price": price,
        "currency": currency.toLowerCase(),
      };

      final url = '${Urls.baseUrl}${Urls.services}/$id';

      final response = await _networkCaller.putRequest(
        url: url,
        body: requestBody,
      );

      if (response.isSuccess) {
        Get.snackbar('Success', 'Service updated successfully!');
        log("Service updated successfully!");
        fetchServices(); // Refresh list
      } else {
        Get.snackbar('Error', response.errorMessage);
        log("Error updating service: ${response.errorMessage}");
      }
    } catch (e) {
      log("Error updating service: $e");
    } finally {
      isProcessing.value = false;
    }
  }

  /// Delete a service
  Future<void> deleteService(String id) async {
    if (isProcessing.value) return;
    isProcessing.value = true;

    try {
      final url = '${Urls.baseUrl}${Urls.services}/$id';
      final response = await _networkCaller.deleteRequest(url: url);

      if (response.isSuccess) {
        Get.snackbar('Success', 'Service deleted successfully!');
        log("Service deleted successfully!");
        fetchServices(); // Refresh list
      } else {
        Get.snackbar('Error', response.errorMessage);
        log("Error deleting service: ${response.errorMessage}");
      }
    } catch (e) {
      log("Error deleting service: $e");
    } finally {
      isProcessing.value = false;
    }
  }

  /// Toggle service status (Active/Inactive)
  Future<void> toggleServiceStatus(String id, bool isActive) async {
    final index = servicesList.indexWhere((s) => s.id == id);
    if (index == -1) return;

    // Store original state for rollback
    final originalStatus = servicesList[index].isActive;

    try {
      // Optimistic update for better UX
      servicesList[index].isActive = isActive;
      servicesList.refresh();

      final url = '${Urls.baseUrl}${Urls.services}/$id';
      final requestBody = {"isActive": isActive};

      final response = await _networkCaller.putRequest(
        url: url,
        body: requestBody,
      );

      if (!response.isSuccess) {
        // Rollback on failure
        servicesList[index].isActive = originalStatus;
        servicesList.refresh();
        Get.snackbar(
          'Error',
          response.errorMessage,
          snackPosition: SnackPosition.BOTTOM,
        );
        log("Error toggling service status: ${response.errorMessage}");
      }
    } catch (e) {
      // Rollback on error
      servicesList[index].isActive = originalStatus;
      servicesList.refresh();
      log("Error toggling service status: $e");
    }
  }
}
