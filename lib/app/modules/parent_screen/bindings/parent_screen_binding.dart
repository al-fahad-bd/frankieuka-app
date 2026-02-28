import 'package:frankieuka/app/modules/client/near_by/controllers/near_by_controller.dart';
import 'package:get/get.dart';
import '../../client/Booking_Invoice/controllers/booking_invoice_controller.dart';
import '../../client/home/controllers/home_controller.dart';
import '../../client/profile/controllers/profile_controller.dart';
import '../controllers/parent_screen_controller.dart';

// Professional Controllers
import '../../Professionals/homeScreen/views/home_screen_view.dart';
import '../../Professionals/bookingInfo/controllers/booking_info_controller.dart';
import '../../Professionals/earningScreen/controllers/earning_screen_controller.dart';
import '../../Professionals/ProfilePro/controllers/profile_pro_controller.dart';

class ParentScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ParentScreenController>(ParentScreenController());
    
    // Client Controllers
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => BookingInvoiceController());
    Get.lazyPut(() => ProfileController());
    Get.lazyPut(() => NearByController());

    // Professional Controllers
    Get.lazyPut(() => HomeScreenController());
    Get.lazyPut(() => BookingInfoController());
    Get.lazyPut(() => EarningScreenController());
    Get.lazyPut(() => ProfileProController());
  }
}