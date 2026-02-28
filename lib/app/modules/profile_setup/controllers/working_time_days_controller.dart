import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:frankieuka/app/modules/profile_setup/views/professional/upload_certificate_portfolio_view.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/services/api_services/api_service.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';
import '../../../../core/constants/api_fields.dart';

class WorkingTimeDaysController extends GetxController {
  final ApiService _apiService = ApiService();
  final isLoading = false.obs;

  // Observable list of selected days
  var selectedDays = <String>[].obs;

  // Observable for start and end time
  var startTime = '10:00 am'.obs;
  var endTime   = '11:00 pm'.obs;

  final List<String> daysOfWeek = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  // Generate time options
  List<String> generatePmTimeOptions() {
    List<String> times = [];
    
    // AM
    for (int hour = 1; hour <= 12; hour++) {
      times.add('${hour.toString().padLeft(2, '0')}:00 am');
      times.add('${hour.toString().padLeft(2, '0')}:30 am');
    }

    // PM
    for (int hour = 1; hour <= 12; hour++) {
      times.add('${hour.toString().padLeft(2, '0')}:00 pm');
      times.add('${hour.toString().padLeft(2, '0')}:30 pm');
    }

    return times;
  }

  void toggleDay(String day) {
    if (selectedDays.contains(day)) {
      selectedDays.remove(day);
    } else {
      selectedDays.add(day);
    }
  }

  bool isDaySelected(String day) {
    return selectedDays.contains(day);
  }

  void updateStartTime(String time) {
    startTime.value = time;
  }

  void updateEndTime(String time) {
    endTime.value = time;
  }

  Future<void> submitWorkingDays() async {
    if (selectedDays.isEmpty) {
      Get.snackbar('Selection Required', 'Please select at least one working day',
          colorText: AppColors.white);
      return;
    }

    isLoading.value = true;
    try {
      final Map<String, dynamic> requestBody = {
        ApiFields.workingDays: selectedDays,
        ApiFields.startTime: startTime.value.toUpperCase(),
        ApiFields.endTime: endTime.value.toUpperCase(),
      };

      print("\n\n===== WORKING DAYS UPDATE REQUEST =====\n${jsonEncode(requestBody)}");

      final response = await _apiService.put<Map<String, dynamic>>(
        path: Urls.updateProfile,
        data: requestBody,
      );

      print("\n\n===== WORKING DAYS UPDATE RESPONSE =====\n${jsonEncode(response)}");

      if (response?['success'] == true) {
        Get.to(() => const UploadCertificatePortfolioView());
      } else {
        Get.snackbar('Error', response?['message'] ?? 'Failed to update working days',
            colorText: AppColors.white);
      }
    } catch (e) {
      print('Unexpected error: $e');
      Get.snackbar('Error', 'Something went wrong. Please try again later',
          colorText: AppColors.white);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    // Initialize with Monday to Friday selected
    selectedDays.addAll(['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday']);
  }
}


