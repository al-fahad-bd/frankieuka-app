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

  final RxString searchQuery = ''.obs;

  final HomeController homeController = Get.find<HomeController>();

  void updateSearchQuery(String query) {
    searchQuery.value = query;
    _filterProfessionals();
  }

  void _filterProfessionals() {
    final allProfessionals = homeController.clientServices;

    filteredProfessionals.value = allProfessionals.where((professional) {
      if (professional.services == null) return false;

      // Category match
      bool categoryMatch = professional.services!.any(
        (service) => service.displayCategory == categoryTitle.value,
      );

      if (!categoryMatch) return false;

      // Search match (name or specialization)
      if (searchQuery.value.isEmpty) return true;

      final query = searchQuery.value.toLowerCase();
      final name = professional.user?.name?.toLowerCase() ?? '';
      final specs = professional.specialization?.join(' ').toLowerCase() ?? '';

      return name.contains(query) || specs.contains(query);
    }).toList();
  }
}
