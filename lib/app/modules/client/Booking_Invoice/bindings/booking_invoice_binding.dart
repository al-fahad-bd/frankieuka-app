import 'package:get/get.dart';

import '../controllers/booking_invoice_controller.dart';

class BookingInvoiceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BookingInvoiceController>(
      () => BookingInvoiceController(),
    );
  }
}
