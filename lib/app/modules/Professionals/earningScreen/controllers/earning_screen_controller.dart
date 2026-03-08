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

  Future<void> fetchEarnings() async {
      isLoading.value = true;
      try {
        final response = await NetworkCaller().getRequest(url: '${Urls.baseUrl}${Urls.getEarnings}');
        if(response.isSuccess){
          final earningDataModel = EarningModel.fromJson(response.responseData!);
          earningData.value = earningDataModel;
          log("Earning data fetched successfully: $earningDataModel");
        } else {
          log('Failed to fetch earning data: ${response.errorMessage}');
        }
      }catch (e) {
        log('Error fetching earning data: $e');
      } finally {
        isLoading.value = false;
      }
    }
}
