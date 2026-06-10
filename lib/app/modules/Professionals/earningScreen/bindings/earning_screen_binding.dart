import 'package:get/get.dart';

import 'package:lavishly/app/modules/Professionals/earningScreen/controllers/earning_screen_controller.dart';

class EarningScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EarningScreenController>(() => EarningScreenController());
  }
}
