import 'package:frankieuka/core/constants/app_images.dart';
import 'package:get/get.dart';

class PaymentController extends GetxController {
  //TODO: Implement PeymentController

  final List<String> paymentCards = [
    AppImages.visa,
    AppImages.masterCard,
    AppImages.americanExpress,
    AppImages.discover
  ];

  /// country and ZIP picker controller
  final selectedCountry = 'United States'.obs;
  final zipCode = ''.obs;

  final List<String> countries = [
    'United States',
    'United Kingdom',
    'Canada',
    'Australia',
    'Germany',
    'France',
    'Japan',
    'India',
    'Bangladesh',
    'Brazil',
    'Mexico',
    'Italy',
    'Spain',
    'Netherlands',
    'Sweden',
  ];

  void updateCountry(String country) {
    selectedCountry.value = country;
  }

  void updateZipCode(String zip) {
    zipCode.value = zip;
  }
}
