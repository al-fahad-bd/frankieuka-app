import 'package:get/get.dart';

import '../controllers/profile_pro_controller.dart';

class ProfileProBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileProController>(
      () => ProfileProController(),
    );
  }
}
