import 'package:flutter/material.dart';
import 'package:lavishly/app/modules/Professionals/setting/views/setting_view.dart';
import 'package:lavishly/core/constants/app_icons.dart';
import 'package:lavishly/core/services/api_services/shared_preferences_helper.dart';
import 'package:get/get.dart';

// CLIENT SCREENS
import '../../client/home/views/home_view.dart';
import '../../client/near_by/views/near_by_view.dart';
import '../../client/Booking_Invoice/views/booking_invoice_view.dart';
import '../../client/Chatbot/views/chatbot_view.dart';
import '../../client/profile/views/profile_view.dart';

// PROFESSIONAL SCREENS
import '../../Professionals/homeScreen/views/home_screen_view.dart';
import '../../Professionals/bookingInfo/views/booking_info_view.dart';
import '../../Professionals/earningScreen/views/earning_screen_view.dart';

class ParentScreenController extends GetxController {
  /// bottom nav bar controller
  final RxInt selectedIndex = 0.obs;
  final RxString userRole = 'LOADING'.obs;

  // CLIENT Navigation Icons
  final List<Map<String, dynamic>> _clientNavIcons = const [
    {'icon': AppIcons.home, 'title': 'Home', 'index': 0},
    {'icon': AppIcons.nearBy, 'title': 'Near By', 'index': 1},
    {'icon': AppIcons.aiChat, 'title': 'AI Assistant', 'index': 3},
    {'icon': AppIcons.profile, 'title': 'Profile', 'index': 4},
  ];

  // PROFESSIONAL Navigation Icons
  final List<Map<String, dynamic>> _profNavIcons = const [
    {'icon': AppIcons.home, 'title': 'Home', 'index': 0},
    {'icon': AppIcons.booking, 'title': 'Booking', 'index': 1},
    {'icon': AppIcons.earning, 'title': 'Earning', 'index': 2},
    {'icon': AppIcons.setting, 'title': 'Settings', 'index': 3},
  ];

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  // CLIENT SCREENS
  final List<Widget> _clientScreens = [
    const HomeView(),
    NearByView(),
    const BookingInvoiceView(),
    const ChatbotView(),
    ProfileView(),
  ];

  // PROFESSIONAL SCREENS
  final List<Widget> _profScreens = [
    const HomeScreenView(),
    BookingInfoView(),
    EarningScreenView(),
    // ProfileProView(),
    SettingView(),
  ];

  List<Map<String, dynamic>> get navIcons => userRole.value == 'CLIENT'
      ? _clientNavIcons
      : (userRole.value == 'LOADING' ? [] : _profNavIcons);

  List<Widget> get screens => userRole.value == 'CLIENT'
      ? _clientScreens
      : (userRole.value == 'LOADING' ? [] : _profScreens);

  @override
  void onInit() {
    super.onInit();
    _detectRole();
  }

  Future<void> _detectRole() async {
    final token = await SharedPreferencesHelper.getValidToken();
    if (token != null) {
      final role = SharedPreferencesHelper.decodeTokenRole(token);
      if (role != null) {
        userRole.value = role.toUpperCase();
        debugPrint(
          '👤 ParentScreenController - Detected Role: ${userRole.value}',
        );
      }
    }
    debugPrint('📱 ParentScreenController initialized');
    debugPrint('📱 Total screens: ${screens.length}');
    debugPrint('📱 Current index: ${selectedIndex.value}');
  }
}
