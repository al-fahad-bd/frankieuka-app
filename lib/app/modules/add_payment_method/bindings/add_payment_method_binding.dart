import 'package:get/get.dart';

import '../controllers/add_payment_method_controller.dart';

class AddPaymentMethodBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentMethodController>(
      () => PaymentMethodController(),
    );
  }
}
