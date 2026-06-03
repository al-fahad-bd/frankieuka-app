import 'package:get/get.dart';

import 'package:lavishly/app/modules/Professionals/bookingInfo/controllers/booking_info_controller.dart';

class BookingInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BookingInfoController>(() => BookingInfoController());
  }
}
