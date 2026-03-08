import 'package:get/get.dart';

import '../controllers/see_all_views_controller.dart';

class SeeAllViewsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SeeAllViewsController>(
      () => SeeAllViewsController(),
    );
  }
}
