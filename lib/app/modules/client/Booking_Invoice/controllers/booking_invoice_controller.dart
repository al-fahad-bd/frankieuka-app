import 'package:get/get.dart';

class BookingInvoiceController extends GetxController {
  var selectedTab = 0.obs;

  void switchTab(int index) {
    selectedTab.value = index;
  }

  // void showBookingDetails() {
  //   Get.to(() => const BookingDetailsView());
  // }
}