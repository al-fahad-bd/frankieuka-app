import 'package:flutter/cupertino.dart';
import 'package:frankieuka/core/services/api_services/api_exception.dart';
import 'package:frankieuka/core/services/api_services/api_service.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';

class SignInController extends GetxController {
  //TODO: Implement SignInController


  /// password visibility controller
  final RxBool isPasswordVisible = false.obs;

  void togglePasswordVisibility(){
    isPasswordVisible.toggle();
  }

  /// remember and forgot password controller
  final RxBool isRememberMe = false.obs;

  void toggleRememberMe(){
    isRememberMe.toggle();
  }


  /// sign in api call method
  final ApiService _apiService = ApiService();

  late TextEditingController emailController = TextEditingController();
  late TextEditingController passwordController = TextEditingController();

  final isSignInLoading = false.obs;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> signIn()async{
    if(isSignInLoading.value) return; // prevent double tap
    if(!formKey.currentState!.validate()) return; // validate form

    isSignInLoading.value = true;

    try{
      // prepare request body
      final requestBody = {
        "email": emailController.text.trim(),
        "password": passwordController.text
      };

      // call api

      final response = await _apiService.post<Map<String,dynamic>>(path: Urls.login,data: requestBody);
      debugPrint('\n==========>> Login response: $response');

      // handle successful response
      if(response!['success'] == true){
        final token = response['data']['token'];

        if(token == null){
          throw 'Token missing in Response';
        }

        // save token
        await _apiService.saveToken(token);
        debugPrint('\n✅ Saved token: $token');

        // Decode token to get user role
        final userRole = _apiService.decodeTokenRole(token);
        debugPrint('👤 User Role: $userRole');

        // Navigate based on role
        if(userRole != null){
          final roleUpper = userRole.toUpperCase();
          
          if(roleUpper == 'CLIENT' || roleUpper == 'PROFESSIONAL' || roleUpper == 'SUPER_ADMIN'){
            // Navigate to common shell screen for all supported roles
            debugPrint('🏠 Navigating to Parent Screen (Role: $userRole)...');
            Get.offAllNamed(Routes.PARENT_SCREEN);
          } else {
            // Unknown role, default to parent screen
            debugPrint('⚠️ Unknown role ($userRole), navigating to default screen...');
            Get.offAllNamed(Routes.PARENT_SCREEN);
          }
        } else {
          // If role not found in token, navigate to default
          debugPrint('⚠️ Role not found in token, navigating to default screen...');
          Get.offAllNamed(Routes.PARENT_SCREEN);
        }
      }else{
        Get.snackbar('Login Error', response['message'] ?? 'Unknown error');
      }

      emailController.clear();
      passwordController.clear();
      isSignInLoading.value = false;

    }on ApiException catch(e){
      debugPrint('API Exception: ${e.message} | Status: ${e.statusCode} | Data: ${e.data}' );

      String errorMsg = 'Login Failed';

      if(e.data is Map<String,dynamic>){
        final data = e.data as Map<String,dynamic>;

        // handle laravel-style validation errors
        if(data.containsKey('errors') && data['errors'] is Map){
          final errors = data["errors"] as Map<String,dynamic>;

          errorMsg = errors.values.first is List ? (errors.values.first as List).first.toString() : errors.values.first.toString();
        }
        // fallback to message field
        else if(data['message'] != null){
          errorMsg = data['message'].toString();
        }else{
         errorMsg = e.message;
        }
        Get.snackbar('Login Failed', errorMsg);
      }
    } catch (e,s){
      debugPrint('\nUnexpected error: $e \nStacktrace: $s');
      Get.snackbar('Error', 'Something went wrong, Please try again later');
    }finally{
      //stop loading
      isSignInLoading.value = false;
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  // @override
  // void onClose() {
  //   // TODO: implement onClose
  //   super.onClose();
  //   emailController.dispose();
  //   passwordController.dispose();
  // }
}
