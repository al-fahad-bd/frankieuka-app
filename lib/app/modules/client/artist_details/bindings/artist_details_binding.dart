import 'package:get/get.dart';

import '../controllers/artist_details_controller.dart';

class ArtistDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ArtistDetailsController>(
      () => ArtistDetailsController(),
    );
  }
}
