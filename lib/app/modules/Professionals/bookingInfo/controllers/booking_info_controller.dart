import 'package:frankieuka/app/modules/Professionals/homeScreen/controllers/home_screen_controller.dart';
import 'package:frankieuka/app/modules/Professionals/homeScreen/model/dashboard_model.dart';
import 'package:get/get.dart';

class BookingInfoController extends GetxController {
  final selectedTab = 0.obs;
  final expandedCards = <String>[].obs;

  /// HomeScreenController থেকে dashboardData নেওয়া হচ্ছে
  final HomeScreenController _homeController = Get.find<HomeScreenController>();

  DashboardModel? get dashboardData => _homeController.dashboardData.value;
  bool get isLoading => _homeController.isLoading.value;

  /// Pending bookings list
  List<BookingItem> get pendingBookings =>
      dashboardData?.data?.bookings?.filteredPendingBookings ?? [];

  /// Upcoming bookings list
  List<BookingItem> get upcomingBookings =>
      dashboardData?.data?.bookings?.filteredUpcomingBookings ?? [];

  /// Past bookings list
  List<BookingItem> get pastBookings =>
      dashboardData?.data?.bookings?.filteredPastBookings ?? [];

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
