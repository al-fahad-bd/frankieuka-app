import 'package:frankieuka/app/modules/client/Booking_Invoice/model/get_booking_model.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';
import 'dart:developer';

class BookingInvoiceController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();

  var selectedTab = 0.obs;
  var isLoading = false.obs;

  var upcomingBookings = <BookingData>[].obs;
  var historyBookings = <BookingData>[].obs;

  @override
  void onInit() {
    super.onInit();
    getBookings();
  }

  void switchTab(int index) {
    selectedTab.value = index;
  }

  Future<void> getBookings({bool showLoader = true}) async {
    try {
      if (showLoader) isLoading.value = true;
      final response = await _networkCaller.getRequest(
        url: '${Urls.baseUrl}${Urls.getBooking}',
      );

      if (response.isSuccess && response.responseData != null) {
        final getBookingModel = GetBookingModel.fromJson(
          response.responseData!,
        );
        final list = getBookingModel.data ?? [];

        // Filter into upcoming and history based on status
        upcomingBookings.value = list.where((b) {
          final s = b.status?.toUpperCase() ?? '';
          return s == 'PENDING' || s == 'ACCEPTED';
        }).toList();

        historyBookings.value = list.where((b) {
          final s = b.status?.toUpperCase() ?? '';
          return s == 'COMPLETED' || s == 'CANCELLED' || s == 'CANCEL';
        }).toList();

        log('✅ Bookings fetched: ${list.length}');
      } else {
        log('❌ Failed to fetch bookings: ${response.errorMessage}');
        Get.snackbar('Error', response.errorMessage);
      }
    } catch (e) {
      log('❌ Error in getBookings: $e');
      Get.snackbar('Error', 'An unexpected error occurred');
    } finally {
      isLoading.value = false;
    }
  }

  // void showBookingDetails() {
  //   Get.to(() => const BookingDetailsView());
  // }
}
