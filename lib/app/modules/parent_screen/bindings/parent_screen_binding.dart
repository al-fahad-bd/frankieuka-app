import 'package:lavishly/app/modules/client/near_by/controllers/near_by_controller.dart';
import 'package:get/get.dart';
import '../../client/Booking_Invoice/controllers/booking_invoice_controller.dart';
import '../../client/Chatbot/controllers/chatbot_controller.dart';
import '../../client/home/controllers/home_controller.dart';
import '../../client/profile/controllers/profile_controller.dart';
import '../controllers/parent_screen_controller.dart';

// Professional Controllers
import 'package:lavishly/app/modules/Professionals/homeScreen/controllers/home_screen_controller.dart';
import 'package:lavishly/app/modules/Professionals/bookingInfo/controllers/booking_info_controller.dart';
import 'package:lavishly/app/modules/Professionals/earningScreen/controllers/earning_screen_controller.dart';
import 'package:lavishly/app/modules/Professionals/ProfilePro/controllers/profile_pro_controller.dart';
import 'package:lavishly/app/modules/Professionals/setting/controllers/setting_controller.dart';

class ParentScreenBinding extends Bindings {
  @override
  void dependencies() {
    // Client Controllers
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => BookingInvoiceController());
    Get.lazyPut(() => ProfileController());
    Get.lazyPut(() => NearByController());
    Get.lazyPut(() => ChatbotController());

    // Professional Controllers
    Get.lazyPut(() => HomeScreenController());
    Get.lazyPut(() => BookingInfoController());
    Get.lazyPut(() => EarningScreenController());
    Get.lazyPut(() => ProfileProController());
    Get.lazyPut(() => SettingController());

    // Parent Controller (instantiated last because its view builds sub-screens that depend on the above)
    Get.put<ParentScreenController>(ParentScreenController());
  }
}
