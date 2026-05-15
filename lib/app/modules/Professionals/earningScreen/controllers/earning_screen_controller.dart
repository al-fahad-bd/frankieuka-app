import 'dart:developer';

import 'package:frankieuka/app/modules/Professionals/earningScreen/model/earning_model.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

class EarningScreenController extends GetxController {

  final Rxn<EarningModel> earningData = Rxn<EarningModel>();
  final selectedTab = 0.obs;
  final isLoading = false.obs;

  void switchTab(int index) {
    selectedTab.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    fetchEarnings();
  }

  Future<void> fetchEarnings({bool showLoader = true}) async {
    if (showLoader) isLoading.value = true;
    try {
      final response = await NetworkCaller().getRequest(url: '${Urls.baseUrl}${Urls.getEarnings}');
      if (response.isSuccess) {
        final earningDataModel = EarningModel.fromJson(response.responseData!);
        earningData.value = earningDataModel;
        log("Earning data fetched successfully: $earningDataModel");
      } else {
        log('Failed to fetch earning data: ${response.errorMessage}');
      }
    } catch (e) {
      log('Error fetching earning data: $e');
    } finally {
      if (showLoader) isLoading.value = false;
    }
  }

  Future<void> payoutRequest(double amount) async {
    isLoading.value = true;
    try {
      final body = {
        "amountCents": (amount * 100).toInt(),
      };
      final response = await NetworkCaller().postRequest(
        url: '${Urls.baseUrl}${Urls.withdraw}',
        body: body,
      );
      if (response.isSuccess) {
        Get.snackbar('Success', 'Withdrawal request sent successfully');
        fetchEarnings(); // Refresh data
      } else {
        Get.snackbar('Error', response.errorMessage);
      }
    } catch (e) {
      log('Error sending withdrawal request: $e');
      Get.snackbar('Error', 'An unexpected error occurred');
    } finally {
      isLoading.value = false;
    }
  }
}
