import 'package:get/get.dart';

import '../controllers/chat_with_prof_controller.dart';

class ChatWithProfBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChatWithProfController>(
      () => ChatWithProfController(),
    );
  }
}
