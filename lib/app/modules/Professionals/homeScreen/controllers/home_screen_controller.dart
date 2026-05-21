import 'dart:developer';
import 'package:flutter/material.dart';

import 'package:frankieuka/app/modules/Professionals/homeScreen/model/dashboard_model.dart';
import 'package:frankieuka/app/modules/Professionals/homeScreen/model/get_my_profile.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

class HomeScreenController extends GetxController {
  final Rxn<GetMyProfile> myProfile = Rxn<GetMyProfile>();
  final Rxn<DashboardModel> dashboardData = Rxn<DashboardModel>();
  final isLoading = false.obs;

  Future<void> onRefresh() async {
    await Future.wait([fetchMyProfile(), getDashboardData()]);
  }

  @override
  void onInit() {
    super.onInit();
    fetchMyProfile();
    getDashboardData();
  }

  Future<void> fetchMyProfile() async {
    isLoading.value = true;
    try {
      final response = await NetworkCaller().getRequest(
        url: '${Urls.baseUrl}${Urls.getProfile}',
      );
      if (response.isSuccess) {
        final profileData = GetMyProfile.fromJson(response.responseData!);
        myProfile.value = profileData;
        log("Profile fetched successfully: $profileData");
      } else {
        log('Failed to fetch profile: ${response.errorMessage}');
      }
    } catch (e) {
      log('Error fetching profile: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getDashboardData() async {
    isLoading.value = true;
    try {
      final response = await NetworkCaller().getRequest(
        url: '${Urls.baseUrl}${Urls.getDashboard}',
      );
      if (response.isSuccess) {
        final dashboardDataModel = DashboardModel.fromJson(
          response.responseData!,
        );
        dashboardData.value = dashboardDataModel;
        log("Dashboard data fetched successfully: $dashboardDataModel");
      } else {
        log('Failed to fetch dashboard data: ${response.errorMessage}');
      }
    } catch (e) {
      log('Error fetching dashboard data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> acceptBooking(String bookingId) async {
    isLoading.value = true;
    try {
      final url =
          '${Urls.baseUrl}${Urls.aecceptBooking.replaceAll('id', bookingId)}';
      final response = await NetworkCaller().patchRequest(url: url);

      if (response.isSuccess) {
        log('✅ Booking accepted: $bookingId');
        Get.snackbar(
          'Success',
          'Booking accepted successfully',
          backgroundColor: const Color(0xFFCCA76A),
          colorText: Colors.white,
        );
        await getDashboardData();
      } else {
        log('❌ Failed to accept booking: ${response.errorMessage}');
        Get.snackbar(
          'Error',
          response.errorMessage,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      log('❌ Error accepting booking: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> declineBooking(String bookingId) async {
    isLoading.value = true;
    try {
      final url =
          '${Urls.baseUrl}${Urls.cancelBooking.replaceAll('id', bookingId)}';
      final response = await NetworkCaller().patchRequest(url: url);

      if (response.isSuccess) {
        log('✅ Booking declined: $bookingId');
        Get.snackbar(
          'Success',
          'Booking declined successfully',
          backgroundColor: const Color(0xFFCCA76A),
          colorText: Colors.white,
        );
        await getDashboardData();
      } else {
        log('❌ Failed to decline booking: ${response.errorMessage}');
        Get.snackbar(
          'Error',
          response.errorMessage,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      log('❌ Error declining booking: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> completeBooking(String bookingId) async {
    isLoading.value = true;
    try {
      final url =
          '${Urls.baseUrl}${Urls.completeBooking.replaceAll('id', bookingId)}';
      final response = await NetworkCaller().patchRequest(url: url);

      if (response.isSuccess) {
        log('✅ Booking completed: $bookingId');
        Get.snackbar(
          'Success',
          'Booking marked as completed',
          backgroundColor: const Color(0xFFCCA76A),
          colorText: Colors.white,
        );
        await getDashboardData();
      } else {
        log('❌ Failed to complete booking: ${response.errorMessage}');
      }
    } catch (e) {
      log('❌ Error completing booking: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> startBooking(String bookingId) async {
    isLoading.value = true;
    try {
      final url =
          '${Urls.baseUrl}${Urls.startBooking.replaceAll('id', bookingId)}';
      final response = await NetworkCaller().patchRequest(url: url);

      if (response.isSuccess) {
        log('✅ Booking started: $bookingId');
        Get.snackbar(
          'Success',
          'Booking started successfully',
          backgroundColor: const Color(0xFFCCA76A),
          colorText: Colors.white,
        );
        await getDashboardData();
      } else {
        log('❌ Failed to start booking: ${response.errorMessage}');
        Get.snackbar(
          'Error',
          response.errorMessage,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      log('❌ Error starting booking: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
