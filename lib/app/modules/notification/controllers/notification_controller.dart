import 'package:lavishly/app/modules/notification/model/get_notification.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();

  final notifications = <NotificationItem>[].obs;
  final isLoading = false.obs;
  final isMarkingRead = false.obs;
  final errorMessage = ''.obs;
  final unreadCount = 0.obs;
  final selectedFilterIndex = 0.obs; // 0: All, 1: Unread

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
    fetchUnreadCountNotification();
  }

  /// Calculated unread count based on list + backend stats
  int get currentUnreadCount {
    final localUnread = notifications.where((n) => !(n.isRead ?? false)).length;
    return unreadCount.value > localUnread ? unreadCount.value : localUnread;
  }

  /// Filtered list based on tab
  List<NotificationItem> get filteredNotifications {
    if (selectedFilterIndex.value == 1) {
      return notifications.where((n) => !(n.isRead ?? false)).toList();
    }
    return notifications;
  }

  Future<void> fetchNotifications() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response =
          await _networkCaller.getRequest(url: Urls.baseUrl + Urls.notification);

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

  /// 1. PATCH request for single notification read
  Future<bool> markSingleNotificationRead(String notificationId) async {
    try {
      final endpoint = Urls.singleNotificationRead.contains(':id')
          ? Urls.singleNotificationRead.replaceAll(':id', notificationId)
          : '${Urls.singleNotificationRead}/$notificationId';
      final url = Urls.baseUrl + endpoint;

      final response = await _networkCaller.patchRequest(url: url);

      if (response.isSuccess) {
        final index = notifications.indexWhere((n) => n.id == notificationId);
        if (index != -1) {
          notifications[index].isRead = true;
          notifications.refresh();
        }
        await fetchUnreadCountNotification();
        return true;
      }
    } catch (e) {
      // Handle error quietly
    }
    return false;
  }

  /// 2. PATCH request for all notifications read
  Future<bool> markAllNotificationRead() async {
    try {
      isMarkingRead.value = true;
      final url = Urls.baseUrl + Urls.allNotificationRead;
      final response = await _networkCaller.patchRequest(url: url);

      if (response.isSuccess) {
        for (var item in notifications) {
          item.isRead = true;
        }
        notifications.refresh();
        unreadCount.value = 0;
        return true;
      }
    } catch (e) {
      // Handle error quietly
    } finally {
      isMarkingRead.value = false;
    }
    return false;
  }

  /// 3. PATCH request for unread notification count
  Future<void> fetchUnreadCountNotification() async {
    try {
      final url = Urls.baseUrl + Urls.unReadCountNotification;
      final response = await _networkCaller.patchRequest(url: url);

      if (response.isSuccess && response.responseData != null) {
        final data = response.responseData!['data'];
        if (data != null) {
          if (data is num) {
            unreadCount.value = data.toInt();
          } else if (data is Map<String, dynamic>) {
            final count = data['unreadCount'] ?? data['count'] ?? 0;
            if (count is num) {
              unreadCount.value = count.toInt();
            }
          }
        }
      }
    } catch (e) {
      // Handle error quietly
    }
  }

  Future<void> refreshNotifications() async {
    await fetchNotifications();
    await fetchUnreadCountNotification();
  }
}
