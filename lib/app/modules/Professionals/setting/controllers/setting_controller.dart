import 'package:frankieuka/core/services/api_services/shared_preferences_helper.dart';
import 'package:frankieuka/app/routes/app_pages.dart';
import 'package:frankieuka/core/services/theme_service.dart';
import 'package:get/get.dart';

class SettingController extends GetxController {
  final count = 0.obs;
  final ThemeService _themeService = ThemeService();
  var isPushNetification = true.obs;
  var isBookingAlert = true.obs;
  var isPaymentAlert = true.obs;
  late var isDarkMode = _themeService.isDarkMode.obs;

    void toggleTheme(bool value) {
    if (isDarkMode.value != value) {
      _themeService.switchTheme();
      isDarkMode.value = value;
    }
  }




  Future<void> logout() async {
    await SharedPreferencesHelper.logout();
    Get.offAllNamed(Routes.SIGN_IN);
  }

  void increment() => count.value++;
}
