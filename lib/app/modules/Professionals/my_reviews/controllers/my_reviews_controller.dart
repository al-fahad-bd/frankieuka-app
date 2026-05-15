import 'dart:developer';
import 'package:get/get.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import '../model/my_review_model.dart';

class MyReviewsController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();

  final RxList<Data> reviews = <Data>[].obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMyReviews();
  }

  Future<void> fetchMyReviews() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await _networkCaller.getRequest(
        url: '${Urls.baseUrl}${Urls.myReviews}',
      );

      if (response.isSuccess && response.responseData != null) {
        final reviewModel = MyReviewModel.fromJson(response.responseData!);
        reviews.value = reviewModel.data ?? [];
        log('✅ My Reviews fetched: ${reviews.length}');
      } else {
        errorMessage.value = response.errorMessage;
        log('❌ My Reviews API Error: ${errorMessage.value}');
      }
    } catch (e) {
      errorMessage.value = 'An unexpected error occurred';
      log('❌ Unexpected Error fetching reviews: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
