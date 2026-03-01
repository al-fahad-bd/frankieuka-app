import 'package:get/get.dart';

class EarningScreenController extends GetxController {
  final selectedTab = 0.obs;

  void switchTab(int index) {
    selectedTab.value = index;
  }
}
