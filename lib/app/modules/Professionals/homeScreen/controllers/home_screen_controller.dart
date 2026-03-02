import 'dart:developer';

import 'package:frankieuka/app/modules/Professionals/homeScreen/model/dashboard_model.dart';
import 'package:frankieuka/app/modules/Professionals/homeScreen/model/get_my_profile.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

class HomeScreenController extends GetxController {
  final Rxn<GetMyProfile> myProfile = Rxn<GetMyProfile>();
  final Rxn<DashboardModel> dashboardData = Rxn<DashboardModel>();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMyProfile();
    getDashboardData();
  }

  Future<void> fetchMyProfile() async {
    isLoading.value = true;
    try {
      final response = await NetworkCaller().getRequest(url: '${Urls.baseUrl}${Urls.getProfile}');
      if(response.isSuccess){
        final profileData = GetMyProfile.fromJson(response.responseData!);
        myProfile.value = profileData;
        log("Profile fetched successfully: $profileData");
      } else {
        log('Failed to fetch profile: ${response.errorMessage}');
      }
    }catch (e) {
      log('Error fetching profile: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getDashboardData() async {
    isLoading.value = true;
    try {
      final response = await NetworkCaller().getRequest(url: '${Urls.baseUrl}${Urls.getDashboard}');
      if(response.isSuccess){
        final dashboardDataModel = DashboardModel.fromJson(response.responseData!);
        dashboardData.value = dashboardDataModel;
        log("Dashboard data fetched successfully: $dashboardDataModel");
      } else {
        log('Failed to fetch dashboard data: ${response.errorMessage}');
      }
    }catch (e) {
      log('Error fetching dashboard data: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
