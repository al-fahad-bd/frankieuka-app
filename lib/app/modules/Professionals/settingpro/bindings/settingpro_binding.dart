import 'package:get/get.dart';

import '../controllers/settingpro_controller.dart';

class SettingproBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingproController>(
      () => SettingproController(),
    );
  }
}
