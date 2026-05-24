import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:frankieuka/app/modules/Professionals/homeScreen/controllers/home_screen_controller.dart';
import 'package:frankieuka/core/constants/api_fields.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/services/api_services/shared_preferences_helper.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class CardAddController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();
  final isLoading = false.obs;
  final isStep1Completed = false.obs;
  final RxString userRole = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserRole();
  }

  Future<void> _loadUserRole() async {
    try {
      final token = await SharedPreferencesHelper.getAccessToken();
      if (token != null) {
        final role = SharedPreferencesHelper.decodeTokenRole(token);
        if (role != null) {
          userRole.value = role;
          log('Loaded User Role inside CardAddController: $role');
        }
      }
    } catch (e) {
      log('Error loading user role inside CardAddController: $e');
    }
  }

  // Form controllers
  final cardNumberController = TextEditingController();
  final expiryController = TextEditingController();
  final cvcController = TextEditingController();
  final cardHolderNameController = TextEditingController();

  // Basic Auth Credentials
  final String username =
      "pk_test_51OYi0mGgnidvUUjmfk325iULHGDch0ElKwm4xQ1oGlhWTepamMOsFVMxMUwwc8kkEYc2ECZkty05nyto3AE5uNg300KfTp6YQS"; // Using Publishable key as username (standard Stripe Basic Auth)
  final String password = "";

  @override
  void onClose() {
    cardNumberController.dispose();
    expiryController.dispose();
    cvcController.dispose();
    cardHolderNameController.dispose();
    super.onClose();
  }

  /// মেইন হ্যান্ডলার ফাংশন
  Future<void> handleAddCard() async {
    if (!_validateFields()) return;

    isLoading.value = true;
    try {
      // ধাপ ১: Basic Auth ব্যবহার করে সরাসরি Payment Method ID তৈরি করা
      final String? paymentMethodId = await _getPaymentMethodIdBasicAuth();

      if (paymentMethodId != null) {
        log('PaymentMethod Created: $paymentMethodId');
        // ধাপ ২: প্রাপ্ত ID টি আপনার নিজের সার্ভারে সেভ করা
        await _saveCardToServer(paymentMethodId);
      }
    } catch (e) {
      log('Process Error: $e');
      Get.snackbar('Error', 'Failed to process card: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  /// Stripe কানেক্ট অ্যাকাউন্ট তৈরি এবং অনবোর্ডিং হ্যান্ডল করা
  Future<void> createStripeAccountAndOnboard() async {
    isLoading.value = true;
    try {
      // ১. HomeScreenController থেকে userID নেওয়া
      String? userID;
      try {
        final homeController = Get.find<HomeScreenController>();
        if (homeController.myProfile.value?.data?.id == null) {
          await homeController.fetchMyProfile();
        }
        userID = homeController.myProfile.value?.data?.id;
      } catch (e) {
        log('HomeScreenController finding/fetching failed: $e');
        // fallback
        try {
          final homeController = Get.put(HomeScreenController());
          await homeController.fetchMyProfile();
          userID = homeController.myProfile.value?.data?.id;
        } catch (e2) {
          log('HomeScreenController fallback failed: $e2');
        }
      }

      if (userID == null || userID.isEmpty) {
        Get.snackbar(
          'Error',
          'Failed to retrieve User ID. Please try again.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      log('Starting Stripe Account creation for User ID: $userID');

      // ২. POST request to createStripeAccount
      final createUrl =
          Urls.baseUrl + Urls.createStripeAccount.replaceAll('userID', userID);
      final createResponse = await _networkCaller.postRequest(
        url: createUrl,
        body: null,
        customTimeout: const Duration(seconds: 120),
      );

      if (!createResponse.isSuccess || createResponse.responseData == null) {
        Get.snackbar(
          'Error',
          createResponse.errorMessage.isNotEmpty
              ? createResponse.errorMessage
              : 'Failed to create Stripe Connect Account',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      final accountId =
          createResponse.responseData!['accountId']?.toString() ??
          createResponse.responseData!['data']?['accountId']?.toString();

      if (accountId == null || accountId.isEmpty) {
        Get.snackbar(
          'Error',
          'Failed to retrieve Stripe Account ID from response.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      log('Stripe Account Created: $accountId. Starting onboarding...');

      // ৩. POST request to successStripeOnboarding
      final onboardUrl =
          Urls.baseUrl +
          Urls.successStripeOnboarding.replaceAll('userID', userID);
      final onboardBody = {
        "account": accountId,
        "refreshUrl": "https://your.app/onboarding/refresh",
        "returnUrl": "https://your.app/onboarding/done",
        "type": "account_onboarding",
      };

      final onboardResponse = await _networkCaller.postRequest(
        url: onboardUrl,
        body: onboardBody,
        customTimeout: const Duration(seconds: 120),
      );

      if (!onboardResponse.isSuccess || onboardResponse.responseData == null) {
        Get.snackbar(
          'Error',
          onboardResponse.errorMessage.isNotEmpty
              ? onboardResponse.errorMessage
              : 'Failed to start Stripe Onboarding process',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      final stripeUrl =
          onboardResponse.responseData!['url']?.toString() ??
          onboardResponse.responseData!['data']?['url']?.toString();

      if (stripeUrl == null || stripeUrl.isEmpty) {
        Get.snackbar(
          'Error',
          'Failed to retrieve onboarding URL from Stripe.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      log('Redirecting to Stripe Onboarding URL via browser: $stripeUrl');

      // ৪. System Browser এ অনবোর্ডিং পেজ ওপেন করা
      final Uri uri = Uri.parse(stripeUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        Get.snackbar(
          'Error',
          'Could not launch Stripe Onboarding URL in browser.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      log('Stripe Onboarding Error: $e');
      Get.snackbar(
        'Error',
        'An unexpected error occurred: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Basic Auth এর মাধ্যমে কার্ড টোকেনাইজ করা
  Future<String?> _getPaymentMethodIdBasicAuth() async {
    try {
      final expParts = expiryController.text.split('/');
      final month = expParts[0].trim();
      final year = "20${expParts[1].trim()}";

      final body = <String, String>{
        "card[number]": cardNumberController.text.replaceAll(' ', ''),
        "card[exp_month]": month,
        "card[exp_year]": year,
        "card[cvc]": cvcController.text.trim(),
        "type": "card",
      };

      final credentials = base64Encode(utf8.encode("$username:$password"));

      final response = await http.post(
        Uri.parse(Urls.createPaymentCard),
        headers: {
          "Content-Type": "application/x-www-form-urlencoded",
          "Authorization": "Basic $credentials",
        },
        body: body,
        encoding: const Utf8Codec(),
      );

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        log('Response Success: $responseData');
        return responseData['id'];
      } else {
        log('Response Error: $responseData');
        Get.snackbar(
          'Error',
          responseData['error']?['message'] ?? 'Failed to process payment data',
        );
        return null;
      }
    } catch (e) {
      log('HTTP Request Error: $e');
      Get.snackbar('Error', 'Something went wrong with the payment provider');
      return null;
    }
  }

  /// ব্যাকএন্ডে কার্ড ডাটা সেভ করা
  Future<void> _saveCardToServer(String paymentMethodId) async {
    final body = {
      ApiFields.paymentMethodId: paymentMethodId,
      ApiFields.makeDefault: true,
    };

    final response = await _networkCaller.postRequest(
      url: Urls.baseUrl + Urls.savePaymentCard,
      body: body,
      customTimeout: const Duration(seconds: 30),
    );

    if (response.isSuccess) {
      log('Card saved to server successfully: ${response.responseData}');
      isStep1Completed.value = true;
      
      if (userRole.value == 'CLIENT') {
        Get.snackbar(
          'Success',
          'Payment Card linked successfully!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: const Duration(seconds: 3),
        );
        Future.delayed(const Duration(seconds: 2), () {
          Get.back();
        });
      } else {
        Get.snackbar(
          'Step 1 Completed',
          'Payment Card linked successfully! Now complete Step 2.',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          duration: const Duration(seconds: 4),
        );
      }
    } else {
      Get.snackbar('Server Error', response.errorMessage);
    }
  }

  /// ইনপুট ভ্যালিডেশন
  bool _validateFields() {
    if (cardNumberController.text.isEmpty ||
        expiryController.text.isEmpty ||
        cvcController.text.isEmpty ||
        cardHolderNameController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields');
      return false;
    }
    if (!expiryController.text.contains('/') ||
        expiryController.text.length < 5) {
      Get.snackbar('Error', 'Invalid expiry date format (MM/YY)');
      return false;
    }
    return true;
  }
}
