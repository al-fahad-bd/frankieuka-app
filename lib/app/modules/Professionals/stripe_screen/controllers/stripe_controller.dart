import 'dart:developer';

import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class StripeController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();
  final RxBool isLoading = false.obs;
  final RxBool isHistoryLoading = false.obs;

  Future<void> createStripeAccount() async {
    if (isLoading.value) return;
    isLoading.value = true;

    try {
      // 1. Create Stripe Connect Account
      final connectResponse = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.stripeConnect}',
        body: {}, // Empty body as per requirement
      );

      if (connectResponse.isSuccess) {
        // 2. Generate Onboarding Link
        final onboardingResponse = await _networkCaller.postRequest(
          url: '${Urls.baseUrl}${Urls.stripeOnboarding}',
          body: {
            "refreshUrl":
                "https://frankieuka.com/onboarding/refresh", // Professional fallback
            "returnUrl":
                "https://frankieuka.com/onboarding/done", // Professional fallback
          },
        );

        if (onboardingResponse.isSuccess &&
            onboardingResponse.responseData != null) {
          final String? url = onboardingResponse.responseData!['data']?['url'];

          if (url != null && url.isNotEmpty) {
            final Uri uri = Uri.parse(url);
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri, mode: LaunchMode.externalApplication);
            } else {
              Get.snackbar('Error', 'Could not open onboarding URL in browser');
            }
          } else {
            Get.snackbar('Error', 'Onboarding URL not found in response');
          }
        } else {
          Get.snackbar('Error', onboardingResponse.errorMessage);
        }
      } else {
        Get.snackbar('Error', connectResponse.errorMessage);
      }
    } catch (e) {
      log("Error during Stripe onboarding: $e");
      Get.snackbar('Error', 'An unexpected error occurred');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getWithdrawHistoryLink() async {
    if (isHistoryLoading.value) return;
    isHistoryLoading.value = true;

    try {
      final response = await _networkCaller.getRequest(
        url: '${Urls.baseUrl}${Urls.stripeLoginLink}',
      );

      if (response.isSuccess && response.responseData != null) {
        final String? url = response.responseData!['data']?['url'];
        if (url != null && url.isNotEmpty) {
          final Uri uri = Uri.parse(url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          } else {
            Get.snackbar('Error', 'Could not open login URL in browser');
          }
        } else {
          Get.snackbar('Error', 'Login link not found in response');
        }
      } else {
        Get.snackbar('Error', response.errorMessage);
      }
    } catch (e) {
      log("Error fetching login link: $e");
      Get.snackbar('Error', 'An unexpected error occurred');
    } finally {
      isHistoryLoading.value = false;
    }
  }
}
