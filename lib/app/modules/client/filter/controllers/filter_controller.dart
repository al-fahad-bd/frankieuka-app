import 'package:get/get.dart';

class FilterController extends GetxController {
  //TODO: Implement FilterController

  /// service rating controller
  final serviceRating = 4.0.obs;
  void updateServiceRating(double rating)=> serviceRating.value = rating;

  /// gender controller
  final RxString selectedGender = 'Women'.obs;
  final List<String> genders = ['Man', 'Women', 'Other'];

  void changeGender(String gender){
    selectedGender.value = gender;
  }



  /// area range controller
  final distance = 5.0.obs;

  void updateDistance(double value) => distance.value = value;

  /// price controller
  final  price = 500.0.obs;

  void updatePrice(double value) => price.value = value;

  void resetFilters() {
    serviceRating.value = 4.0;
    selectedGender.value = 'Women';
    distance.value = 5.0;
    price.value = 500.0;
  }
}
