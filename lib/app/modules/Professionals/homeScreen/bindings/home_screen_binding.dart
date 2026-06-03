import 'package:get/get.dart';

import 'package:lavishly/app/modules/Professionals/homeScreen/controllers/home_screen_controller.dart';

class HomeScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeScreenController>(() => HomeScreenController());
  }
}
