import 'package:frankieuka/app/modules/client/home/controllers/home_controller.dart';
import 'package:get/get.dart';

class FavouriteController extends GetxController {
  final HomeController homeController = Get.find<HomeController>();

  @override
  void onInit() {
    super.onInit();
    homeController.fetchFavorites();
  }
}
