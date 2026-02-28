import 'package:frankieuka/core/services/api_services/api_service.dart';
import 'package:frankieuka/core/services/theme_service.dart';
import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';

class ProfileProController extends GetxController {
  final ApiService _apiService = ApiService();
  final ThemeService _themeService = ThemeService();

  var selectedTab = 0.obs;
  late var isDarkMode = _themeService.isDarkMode.obs;

  void switchTab(int index) {
    selectedTab.value = index;
  }

  void toggleTheme(bool value) {
    if (isDarkMode.value != value) {
      _themeService.switchTheme();
      isDarkMode.value = value;
    }
  }

  Future<void> logout() async {
    await _apiService.logout();
    Get.offAllNamed(Routes.SIGN_IN);
  }
}
