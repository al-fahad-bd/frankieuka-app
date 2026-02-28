import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/services/api_services/api_exception.dart';
import 'package:frankieuka/core/services/api_services/api_service.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';

class SignUpController extends GetxController {

  /// user role controller
  final RxString selectedUserRole = ''.obs;
  void toggleUserRole(String role){
    selectedUserRole.value = role;
  }

   String? userEmail;
   String? userRole;



  /// Email verification controller


    /// create account api call method
    final ApiService apiService = ApiService();

    late TextEditingController emailController = TextEditingController();
    final isSignUpLoading = false.obs;
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    Future<void> signUp()async{
      if(isSignUpLoading.value) return; // prevent double tap
      if(formKey.currentState?.validate() != true) return; // validate form

      isSignUpLoading.value = true;
      try {
        final email = emailController.text.trim();
        final role = selectedUserRole.value.toUpperCase();

        // prepare request body
        final Map<String, dynamic> requestBody = {
          "email": email,
          "role": role,
        };

        debugPrint('\n\n ========>> Sign up request: $requestBody to ${Urls.signUp}');

        // call api
        final response = await apiService.post<Map<String, dynamic>>(
          path: Urls.signUp,
          data: requestBody,
        );

        debugPrint('\n\n ========>> Sign up response: $response');



        // handle successful response
        if (response!['success'] == true) {
          debugPrint('\n\naccount created and a verification code is sent to your email');

          userRole = role;
          userEmail = email;
          Get.toNamed(Routes.EMAIL_VARIFICATION);
          
          // Clear only on success
          emailController.clear();
          selectedUserRole.value = '';
        } else {
          Get.snackbar('Sign up error!', response['message'] ?? 'Unknown error',
              colorText: AppColors.white);
        }

        isSignUpLoading.value = false;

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
      } finally {
        isSignUpLoading.value = false;
      }

    }


    @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    emailController = TextEditingController();
  }


    // @override
    // void onClose() {
    //   // TODO: implement onClose
    //   super.onClose();
    //   emailController.dispose();
    //
    // }




}
