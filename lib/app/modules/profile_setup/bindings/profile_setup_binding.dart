import 'package:frankieuka/app/modules/profile_setup/controllers/expertise_controller.dart';
import 'package:frankieuka/app/modules/profile_setup/controllers/upload_certificate_porfolio_controller.dart';
import 'package:frankieuka/app/modules/profile_setup/controllers/working_time_days_controller.dart';
import 'package:get/get.dart';

import '../controllers/profile_setup_controller.dart';

class ProfileSetupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileSetupController>(() => ProfileSetupController());
    Get.lazyPut<ExpertiseController>(() => ExpertiseController());
    Get.lazyPut<WorkingTimeDaysController>(() => WorkingTimeDaysController());
    Get.lazyPut<UploadCertificatePorfolioController>(
      () => UploadCertificatePorfolioController(),
    );
    // Get.lazyPut<SignUpController>(
    //   () => SignUpController(),
    // );
  }
}
