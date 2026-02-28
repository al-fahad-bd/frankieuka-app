import 'package:frankieuka/app/modules/profile_setup/controllers/expertise_controller.dart';
import 'package:get/get.dart';

import '../controllers/profile_setup_controller.dart';

class ProfileSetupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileSetupController>(
      () => ProfileSetupController(),
    );
    Get.lazyPut<ExpertiseController>(
      () => ExpertiseController(),
    );
    // Get.lazyPut<SignUpController>(
    //   () => SignUpController(),
    // );
  }
}
