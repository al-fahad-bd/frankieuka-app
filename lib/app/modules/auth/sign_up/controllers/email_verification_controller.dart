import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:frankieuka/app/modules/auth/sign_up/controllers/sign_up_controller.dart';
import 'package:frankieuka/core/services/api_services/api_service.dart';
import 'package:get/get.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/services/api_services/api_exception.dart';
import '../../../../../core/urls/urls.dart';
import '../../../../routes/app_pages.dart';

class EmailVerificationController extends GetxController {

  // TIMER
  var countdown = 300.obs;
  Timer? _timer;

  void startTimer() {
    countdown.value = 300;
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value > 0) {
        countdown.value--;
      } else {
        timer.cancel();
      }
    });
  }

  void resendCode() {
    if (countdown.value == 0) {
      startTimer();
      // resendOtp();
    }
  }



  final ApiService _apiService = ApiService();

  final signUpController = Get.find<SignUpController>();

  final TextEditingController otpController = TextEditingController();
  final isLoading = false.obs;

  Future<void> verifyEmail()async{
    if(isLoading.value) return; // prevent double tap
    // if(formKey.currentState?.validate() != true) return; // validate formKey

    isLoading.value = true;

    try{
      // prepare request body
      final Map<String,dynamic> requestBody = {
        "email": signUpController.userEmail,
        "otp": otpController.text.trim(),
      };

      // call api
      final response = await _apiService.post<Map<String,dynamic>>(path: Urls.verifyOtp,data: requestBody,);
      debugPrint('\n\n ========>> Sign up response: $response');

      // handle successful response
      if(response!['success'] == true){
        debugPrint('\n\nEmail verified!!!');
        final token = response['data'];

        if(token == null || token.toString().isEmpty){
          throw 'Token missing in Response';
        }

        // save token
        await _apiService.saveToken(token.toString());
        debugPrint('\nsaved token: $token');

        //navigate to profile setup screen
        Get.offAndToNamed(Routes.PROFILE_SETUP);
      }else{
        Get.snackbar('Sign up error!', response['message'] ?? 'Unknown error',colorText: AppColors.white);
      }

    }on ApiException catch (e){
      debugPrint('API Exception: ${e.message} | Status: ${e.statusCode} | data: ${e.data}');
      String errorMsg = 'Sign up failed';

      if(e.data is Map<String,dynamic>){
        final data = e.data as Map<String,dynamic>;

        // handle laravel-style validation error
        if(data.containsKey('errors') && data['errors'] is Map){
          final errors = data['errors'] as Map<String,dynamic>;

          errorMsg = errors.values.first is List ? (errors.values.first as List).first.toString() : errors.values.first.toString();
        }else if (data['message'] != null){
          errorMsg = data['message'].toString();
        }else{
          errorMsg = e.message.toString();
        }
        Get.snackbar('Sign up failed!', errorMsg, colorText: AppColors.white);
      }
    }catch(e,s){
      debugPrint('\nUnexpected Error: $e \n Stacktrace: $s');
      Get.snackbar('Error', 'Something went wrong, Please try again later',colorText: AppColors.white);
    }finally{
      otpController.clear();
      isLoading.value = false;
    }

  }


  String get formattedTime {
    int minutes = countdown.value ~/ 60;
    int seconds = countdown.value % 60;
    return '${minutes.toString().padLeft(1, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
    _timer?.cancel();
  }

}