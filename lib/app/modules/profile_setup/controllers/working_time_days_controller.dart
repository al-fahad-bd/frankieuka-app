import 'dart:convert';
import 'package:lavishly/app/routes/app_pages.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';
import 'package:lavishly/core/utils/utils.dart';
import 'package:get/get.dart';
import '../../../../core/constants/api_fields.dart';

class WorkingTimeDaysController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();
  final isLoading = false.obs;

  // Observable list of selected days
  var selectedDays = <String>[].obs;

  // Observable for start and end time
  var startTime = '10:00 am'.obs;
  var endTime = '11:00 pm'.obs;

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
      Utils.showInfoSnackBar(
        title: 'Selection Required',
        message: 'Please select at least one working day',
      );
      return;
    }

    isLoading.value = true;
    try {
      final Map<String, dynamic> requestBody = {
        ApiFields.workingDays: selectedDays.toList(),
        ApiFields.startTime: startTime.value.toUpperCase(),
        ApiFields.endTime: endTime.value.toUpperCase(),
      };

      print(
        "\n\n===== WORKING DAYS UPDATE REQUEST =====\n${jsonEncode(requestBody)}",
      );

      final response = await _networkCaller.putRequest(
        url: '${Urls.baseUrl}${Urls.updateProfile}',
        body: requestBody,
      );

      print(
        "\n\n===== WORKING DAYS UPDATE RESPONSE =====\n${jsonEncode(response.responseData)}",
      );

      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;
        if (responseData['success'] == true) {
          Get.toNamed(Routes.UPLOAD_PORTFOLIO);
        } else {
          Utils.showErrorSnackBar(
            title: 'Error',
            message: responseData['message'] ?? 'Failed to update working days',
          );
        }
      } else {
        Utils.showErrorSnackBar(
          title: 'Error',
          message: response.errorMessage,
        );
      }
    } catch (e) {
      print('Unexpected error: $e');
      Utils.showErrorSnackBar(
        title: 'Error',
        message: 'Something went wrong. Please try again later',
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    // Initialize with Monday to Friday selected
    selectedDays.addAll([
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
    ]);
  }
}
