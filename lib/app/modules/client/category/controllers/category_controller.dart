import 'package:frankieuka/app/modules/client/home/controllers/home_controller.dart';
import 'package:frankieuka/app/modules/client/home/model/client_service_model.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {
  final RxString categoryTitle = ''.obs;
  final RxList<Data> filteredProfessionals = <Data>[].obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      categoryTitle.value = Get.arguments as String;
      _filterProfessionals();
    }
  }

  final HomeController homeController = Get.find<HomeController>();

  void _filterProfessionals() {
    final allProfessionals = homeController.clientServices;

    filteredProfessionals.value = allProfessionals.where((professional) {
      if (professional.services == null) return false;
      return professional.services!.any(
        (service) => service.displayCategory == categoryTitle.value,
      );
    }).toList();
  }
}
