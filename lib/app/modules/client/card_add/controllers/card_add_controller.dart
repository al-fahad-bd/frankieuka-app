import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:frankieuka/app/routes/app_pages.dart';
import 'package:frankieuka/core/constants/api_fields.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class CardAddController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();
  final isLoading = false.obs;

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
    );

    if (response.isSuccess) {
      log('Card saved to server successfully: ${response.responseData}');
      Get.snackbar('Success', 'Card added successfully');
      Get.offAllNamed(Routes.PARENT_SCREEN);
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
