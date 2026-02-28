import 'package:get/get.dart';


class BookingInfoController extends GetxController {
  final selectedTab = 0.obs;
  final expandedCards = <String>[].obs;

  void changeTab(int index) {
    selectedTab.value = index;
  }

  void toggleCardExpansion(String cardId) {
    if (expandedCards.contains(cardId)) {
      expandedCards.remove(cardId);
    } else {
      expandedCards.add(cardId);
    }
  }

  bool isCardExpanded(String cardId) {
    return expandedCards.contains(cardId);
  }
}
