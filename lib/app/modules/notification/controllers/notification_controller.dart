import 'package:frankieuka/app/modules/notification/model/get_notification.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();
  
  final notifications = <NotificationItem>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final response = await _networkCaller.getRequest(url: Urls.baseUrl + Urls.notification);
      
      if (response.isSuccess && response.responseData != null) {
        final model = GetNotification.fromJson(response.responseData!);
        notifications.assignAll(model.data?.list ?? []);
      } else {
        errorMessage.value = response.errorMessage;
      }
    } catch (e) {
      errorMessage.value = 'An unexpected error occurred';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshNotifications() async {
    await fetchNotifications();
  }
}
