import 'package:get/get.dart';
import '../controllers/stripe_controller.dart';

class StripeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StripeController>(
      () => StripeController(),
    );
  }
}
