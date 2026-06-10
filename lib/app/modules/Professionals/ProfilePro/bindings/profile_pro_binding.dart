import 'package:get/get.dart';

import 'package:lavishly/app/modules/Professionals/ProfilePro/controllers/profile_pro_controller.dart';

class ProfileProBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileProController>(() => ProfileProController());
  }
}
