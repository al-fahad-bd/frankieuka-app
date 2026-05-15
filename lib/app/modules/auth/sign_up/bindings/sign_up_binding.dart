import 'package:frankieuka/app/modules/auth/sign_up/controllers/email_verification_controller.dart';
import 'package:get/get.dart';

import '../controllers/sign_up_controller.dart';

class SignUpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignUpController>(
      () => SignUpController(),
    );
    Get.lazyPut<EmailVerificationController>(
      () => EmailVerificationController(),
    );
  }
}
