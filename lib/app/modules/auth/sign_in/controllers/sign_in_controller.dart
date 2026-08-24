import 'dart:developer';

import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/services/api_services/shared_preferences_helper.dart';
import 'package:lavishly/core/urls/urls.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../routes/app_pages.dart';

class SignInController extends GetxController {
  /// password visibility controller
  final RxBool isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.toggle();
  }

  /// remember and forgot password controller
  final RxBool isRememberMe = false.obs;

  void toggleRememberMe() {
    isRememberMe.toggle();
  }

  /// sign in api call method
  final NetworkCaller _networkCaller = NetworkCaller();

  late TextEditingController emailController = TextEditingController();
  late TextEditingController passwordController = TextEditingController();

  final isSignInLoading = false.obs;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> signIn() async {
    if (isSignInLoading.value) return; // prevent double tap
    if (!formKey.currentState!.validate()) return; // validate form

    isSignInLoading.value = true;

    try {
      // prepare request body
      final requestBody = {
        "email": emailController.text.trim(),
        "password": passwordController.text,
      };

      // call api

      final response = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.login}',
        body: requestBody,
        useToken: false,
      );
      debugPrint('\n==========>> Login response: ${response.responseData}');

      // handle successful response
      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;

        if (responseData['success'] == true) {
          final token = responseData['data']['token'];

          if (token == null) {
            throw 'Token missing in Response';
          }

          // save token
          await SharedPreferencesHelper.saveAccessToken(token);
          debugPrint('\n✅ Saved token successfully');

          // Decode token to get user role
          final userRole = SharedPreferencesHelper.decodeTokenRole(token);
          debugPrint('👤 User Role: $userRole');

          // Navigate based on role
          if (userRole != null) {
            final roleUpper = userRole.toUpperCase();

            if (roleUpper == 'CLIENT' ||
                roleUpper == 'PROFESSIONAL' ||
                roleUpper == 'SUPER_ADMIN') {
              // Navigate to common shell screen for all supported roles
              debugPrint('🏠 Navigating to Parent Screen (Role: $userRole)...');
              Get.offAllNamed(Routes.PARENT_SCREEN);
            } else {
              // Unknown role, default to parent screen
              debugPrint(
                '⚠️ Unknown role ($userRole), navigating to default screen...',
              );
              Get.offAllNamed(Routes.PARENT_SCREEN);
            }
          } else {
            // If role not found in token, navigate to default
            debugPrint(
              '⚠️ Role not found in token, navigating to default screen...',
            );
            Get.offAllNamed(Routes.PARENT_SCREEN);
          }
        } else {
          Get.snackbar(
            'Login Error',
            responseData['message'] ?? 'Unknown error',
          );
        }
      } else {
        Get.snackbar('Login Failed', response.errorMessage);
      }

      emailController.clear();
      passwordController.clear();
      isSignInLoading.value = false;
    } catch (e, s) {
      debugPrint('\nUnexpected error: $e \nStacktrace: $s');
      Get.snackbar('Error', 'Something went wrong, Please try again later');
    } finally {
      //stop loading
      isSignInLoading.value = false;
    }
  }

  static bool _isGoogleInitialized = false;

  Future<void> _ensureGoogleInitialized() async {
    if (!_isGoogleInitialized) {
      try {
        await GoogleSignIn.instance.initialize(
          serverClientId:
              '161882925143-1hnuti3cop70s6q5otcqucv5hb0rcr7g.apps.googleusercontent.com',
        );
        _isGoogleInitialized = true;
      } catch (e) {
        debugPrint('GoogleSignIn initialize warning: $e');
        _isGoogleInitialized = true;
      }
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      // 1. Show role selection dialog
      final selectedRole = await _showRoleSelectionDialog();
      if (selectedRole == null) return;

      isSignInLoading.value = true;

      // 2. Ensure Google Sign-In is initialized with serverClientId
      await _ensureGoogleInitialized();

      // 3. Trigger Google Sign-In
      final GoogleSignInAccount googleUser = await GoogleSignIn.instance
          .authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      final String? idToken = googleAuth.idToken;

      if (idToken == null) {
        Get.snackbar('Error', 'Failed to get ID Token from Google');
        isSignInLoading.value = false;
        return;
      }

      // 4. Call backend API
      final requestBody = {"role": selectedRole, "idToken": idToken};

      final response = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.google}',
        body: requestBody,
        useToken: false,
      );

      debugPrint(
        '\n==========>> Google Login response: ${response.responseData}',
      );

      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;

        if (responseData['success'] == true) {
          final token = responseData['data']['token'];
          if (token == null) throw 'Token missing in Response';

          // Extract actual user role from token or response data
          final String? actualRole =
              SharedPreferencesHelper.decodeTokenRole(token) ??
              responseData['data']?['user']?['role'] ??
              responseData['data']?['role'];

          debugPrint(
            '🔍 Selected Role: $selectedRole, Returned Role: $actualRole',
          );

          // If role doesn't match selected role, block navigation and show alert dialog
          if (actualRole != null &&
              actualRole.toString().toUpperCase() !=
                  selectedRole.toUpperCase()) {
            debugPrint(
              '⚠️ Role Mismatch! Registered: $actualRole, Selected: $selectedRole',
            );
            await _showRoleMismatchDialog(
              registeredRole: actualRole.toString().toUpperCase(),
              selectedRole: selectedRole.toUpperCase(),
            );
            return;
          }

          await SharedPreferencesHelper.saveAccessToken(token);
          debugPrint('\n✅ Saved Google token successfully');

          // Navigate based on profile completion status
          final dataMap = responseData['data'];
          final bool isProfileComplete =
              (dataMap is Map) &&
              (dataMap['isProfileCompleted'] == true ||
                  dataMap['isProfileComplete'] == true ||
                  (dataMap['user'] is Map &&
                      (dataMap['user']['isProfileCompleted'] == true ||
                          dataMap['user']['isProfileComplete'] == true)));

          final String userRole = actualRole ?? selectedRole;

          if (isProfileComplete) {
            debugPrint('🏠 Profile complete, navigating to Parent Screen...');
            Get.offAllNamed(Routes.PARENT_SCREEN);
          } else {
            debugPrint('📝 Profile incomplete (Role: $userRole)...');
            if (userRole.toUpperCase() == 'CLIENT') {
              debugPrint(
                '🏠 Navigating CLIENT with incomplete profile to Parent Screen with alert dialog...',
              );
              Get.offAllNamed(Routes.PARENT_SCREEN);
              Future.delayed(const Duration(milliseconds: 500), () {
                _showClientIncompleteProfileDialog();
              });
            } else {
              debugPrint(
                '🏠 Navigating PROFESSIONAL with incomplete profile to Parent Screen with alert dialog...',
              );
              Get.offAllNamed(Routes.PARENT_SCREEN);
              Future.delayed(const Duration(milliseconds: 500), () {
                _showProfessionalIncompleteProfileDialog();
              });
            }
          }
        } else {
          final String msg = responseData['message'] ?? 'Unknown error';
          log("error login $msg");
          if (_isRoleErrorMessage(msg)) {
            await _showRoleMismatchDialog(
              registeredRole: msg.toUpperCase().contains('CLIENT')
                  ? 'CLIENT'
                  : 'PROFESSIONAL',
              selectedRole: selectedRole,
              customMessage: msg,
            );
          } else {
            Get.snackbar('Login Error', msg);
          }
        }
      } else {
        log("error login failed ${response.errorMessage}");
        if (_isRoleErrorMessage(response.errorMessage)) {
          await _showRoleMismatchDialog(
            registeredRole:
                response.errorMessage.toUpperCase().contains('CLIENT')
                ? 'CLIENT'
                : 'PROFESSIONAL',
            selectedRole: selectedRole,
            customMessage: response.errorMessage,
          );
        } else {
          Get.snackbar('Login Failed', response.errorMessage);
        }
      }
    } on GoogleSignInException catch (e) {
      debugPrint('Google Sign-In Exception: ${e.code} - ${e.description}');
      if (e.code == GoogleSignInExceptionCode.canceled) {
        // User canceled sign-in flow cleanly
        return;
      }
      Get.snackbar('Google Sign-In Error', e.description ?? 'Sign in failed');
    } catch (e, s) {
      debugPrint(
        '\nUnexpected error during Google Sign-In: $e \nStacktrace: $s',
      );
      Get.snackbar('Error', 'Google Sign-In failed');
    } finally {
      isSignInLoading.value = false;
    }
  }

  Future<void> signInWithApple() async {
    try {
      // 1. Show role selection dialog
      final selectedRole = await _showRoleSelectionDialog();
      if (selectedRole == null) return;

      isSignInLoading.value = true;

      // 2. Trigger Apple Sign-In
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final String? idToken = credential.identityToken;

      if (idToken == null) {
        Get.snackbar('Error', 'Failed to get Identity Token from Apple');
        isSignInLoading.value = false;
        return;
      }

      // 3. Call backend API
      final requestBody = {"role": selectedRole, "idToken": idToken};

      final response = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.apple}',
        body: requestBody,
        useToken: false,
      );

      debugPrint(
        '\n==========>> Apple Login response: ${response.responseData}',
      );

      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;

        if (responseData['success'] == true) {
          final token = responseData['data']['token'];
          if (token == null) throw 'Token missing in Response';

          // Extract actual user role from token or response data
          final String? actualRole =
              SharedPreferencesHelper.decodeTokenRole(token) ??
              responseData['data']?['user']?['role'] ??
              responseData['data']?['role'];

          debugPrint(
            '🔍 Selected Role: $selectedRole, Returned Role: $actualRole',
          );

          // If role doesn't match selected role, block navigation and show alert dialog
          if (actualRole != null &&
              actualRole.toString().toUpperCase() !=
                  selectedRole.toUpperCase()) {
            debugPrint(
              '⚠️ Role Mismatch! Registered: $actualRole, Selected: $selectedRole',
            );
            await _showRoleMismatchDialog(
              registeredRole: actualRole.toString().toUpperCase(),
              selectedRole: selectedRole.toUpperCase(),
            );
            return;
          }

          await SharedPreferencesHelper.saveAccessToken(token);
          debugPrint('\n✅ Saved Apple token successfully');

          // Navigate based on profile completion status
          final dataMap = responseData['data'];
          final bool isProfileComplete =
              (dataMap is Map) &&
              (dataMap['isProfileCompleted'] == true ||
                  dataMap['isProfileComplete'] == true ||
                  (dataMap['user'] is Map &&
                      (dataMap['user']['isProfileCompleted'] == true ||
                          dataMap['user']['isProfileComplete'] == true)));

          final String userRole = actualRole ?? selectedRole;

          if (isProfileComplete) {
            debugPrint('🏠 Profile complete, navigating to Parent Screen...');
            Get.offAllNamed(Routes.PARENT_SCREEN);
          } else {
            debugPrint('📝 Profile incomplete (Role: $userRole)...');
            if (userRole.toUpperCase() == 'CLIENT') {
              debugPrint(
                '🏠 Navigating CLIENT with incomplete profile to Parent Screen with alert dialog...',
              );
              Get.offAllNamed(Routes.PARENT_SCREEN);
              Future.delayed(const Duration(milliseconds: 500), () {
                _showClientIncompleteProfileDialog();
              });
            } else {
              debugPrint(
                '🏠 Navigating PROFESSIONAL with incomplete profile to Parent Screen with alert dialog...',
              );
              Get.offAllNamed(Routes.PARENT_SCREEN);
              Future.delayed(const Duration(milliseconds: 500), () {
                _showProfessionalIncompleteProfileDialog();
              });
            }
          }
        } else {
          final String msg = responseData['message'] ?? 'Unknown error';
          if (_isRoleErrorMessage(msg)) {
            await _showRoleMismatchDialog(
              registeredRole: msg.toUpperCase().contains('CLIENT')
                  ? 'CLIENT'
                  : 'PROFESSIONAL',
              selectedRole: selectedRole,
              customMessage: msg,
            );
          } else {
            Get.snackbar('Login Error', msg);
          }
        }
      } else {
        if (_isRoleErrorMessage(response.errorMessage)) {
          await _showRoleMismatchDialog(
            registeredRole:
                response.errorMessage.toUpperCase().contains('CLIENT')
                ? 'CLIENT'
                : 'PROFESSIONAL',
            selectedRole: selectedRole,
            customMessage: response.errorMessage,
          );
        } else {
          Get.snackbar('Login Failed', response.errorMessage);
        }
      }
    } catch (e, s) {
      debugPrint(
        '\nUnexpected error during Apple Sign-In: $e \nStacktrace: $s',
      );
      Get.snackbar('Error', 'Apple Sign-In failed');
    } finally {
      isSignInLoading.value = false;
    }
  }

  bool _isRoleErrorMessage(String message) {
    final upperMsg = message.toUpperCase();
    return upperMsg.contains('ROLE') ||
        upperMsg.contains('CLIENT') ||
        upperMsg.contains('PROFESSIONAL') ||
        upperMsg.contains('ALREADY REGISTERED') ||
        upperMsg.contains('EXISTS');
  }

  Future<void> _showClientIncompleteProfileDialog() async {
    await Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        elevation: 8,
        backgroundColor: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(22.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64.w,
                height: 64.w,
                decoration: BoxDecoration(
                  color: const Color(0xFFCCA76A).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.assignment_outlined,
                  color: const Color(0xFFCCA76A),
                  size: 32.sp,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Complete Account Setup',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Urbanist',
                  color: const Color(0xFF001A51),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.h),
              Text(
                'To enjoy seamless service booking, please complete your account setup:',
                style: TextStyle(
                  fontSize: 13.sp,
                  color: Colors.grey.shade600,
                  fontFamily: 'Urbanist',
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F8FA),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: const BoxDecoration(
                        color: Color(0xFF001A51),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '1',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '1st: Update Your Profile',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13.sp,
                              color: const Color(0xFF001A51),
                              fontFamily: 'Urbanist',
                            ),
                          ),
                          Text(
                            'Provide your contact & personal details',
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey.shade600,
                              fontFamily: 'Urbanist',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F8FA),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: const BoxDecoration(
                        color: Color(0xFFCCA76A),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '2',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '2nd: Add Payment Card',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13.sp,
                              color: const Color(0xFF001A51),
                              fontFamily: 'Urbanist',
                            ),
                          ),
                          Text(
                            'Add your card for fast & secure bookings',
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey.shade600,
                              fontFamily: 'Urbanist',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 22.h),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey.shade300),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      onPressed: () => Get.back(),
                      child: Text(
                        'Later',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: Colors.grey.shade700,
                          fontFamily: 'Urbanist',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF001A51),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      onPressed: () {
                        Get.back();
                        Get.toNamed(Routes.EDIT_PROFILE);
                      },
                      child: Text(
                        'Update Profile',
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          fontFamily: 'Urbanist',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  Future<void> _showProfessionalIncompleteProfileDialog() async {
    await Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        elevation: 8,
        backgroundColor: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(22.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64.w,
                height: 64.w,
                decoration: BoxDecoration(
                  color: const Color(0xFFCCA76A).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.assignment_outlined,
                  color: const Color(0xFFCCA76A),
                  size: 32.sp,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Complete Account Setup',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Urbanist',
                  color: const Color(0xFF001A51),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.h),
              Text(
                'To start receiving bookings, please complete your account setup:',
                style: TextStyle(
                  fontSize: 13.sp,
                  color: Colors.grey.shade600,
                  fontFamily: 'Urbanist',
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F8FA),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: const BoxDecoration(
                        color: Color(0xFF001A51),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '1',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '1st: Profile Update',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13.sp,
                              color: const Color(0xFF001A51),
                              fontFamily: 'Urbanist',
                            ),
                          ),
                          Text(
                            'Provide your contact & professional details',
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey.shade600,
                              fontFamily: 'Urbanist',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F8FA),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: const BoxDecoration(
                        color: Color(0xFFCCA76A),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '2',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '2nd: Payment Methods',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13.sp,
                              color: const Color(0xFF001A51),
                              fontFamily: 'Urbanist',
                            ),
                          ),
                          Text(
                            'Add payment methods to manage transactions',
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey.shade600,
                              fontFamily: 'Urbanist',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 22.h),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey.shade300),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      onPressed: () => Get.back(),
                      child: Text(
                        'Later',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: Colors.grey.shade700,
                          fontFamily: 'Urbanist',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF001A51),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      onPressed: () {
                        Get.back();
                        Get.toNamed(Routes.UPDATE_PROFILE);
                      },
                      child: Text(
                        'Update Profile',
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          fontFamily: 'Urbanist',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  Future<void> _showRoleMismatchDialog({
    required String registeredRole,
    required String selectedRole,
    String? customMessage,
  }) async {
    final String displayRegisteredRole =
        registeredRole.toUpperCase() == 'CLIENT' ? 'CLIENT' : 'STYLIST';
    final String displaySelectedRole = selectedRole.toUpperCase() == 'CLIENT'
        ? 'CLIENT'
        : 'STYLIST';

    String message =
        customMessage ??
        'This email account is already registered as a "$displayRegisteredRole". You selected "$displaySelectedRole". Please select the "$displayRegisteredRole" role to sign in.';
    message = message
        .replaceAll('PROFESSIONAL', 'STYLIST')
        .replaceAll('professional', 'STYLIST');

    await Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        elevation: 5,
        backgroundColor: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60.w,
                height: 60.w,
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.warning_amber_rounded,
                  color: Colors.amber.shade800,
                  size: 34.sp,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Role Mismatch Warning',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Urbanist',
                  color: const Color(0xFF001A51),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10.h),
              Text(
                message,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade700,
                  fontFamily: 'Urbanist',
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF001A51),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                  ),
                  onPressed: () => Get.back(),
                  child: Text(
                    'OK',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontFamily: 'Urbanist',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  Future<String?> _showRoleSelectionDialog() async {
    return await Get.dialog<String>(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Select Your Role',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Urbanist',
                ),
              ),
              SizedBox(height: 20.h),
              _buildRoleOption('STYLIST', 'PROFESSIONAL', Icons.work_outline),
              SizedBox(height: 12.h),
              _buildRoleOption('CLIENT', 'CLIENT', Icons.person_outline),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleOption(String label, String value, IconData icon) {
    return InkWell(
      onTap: () => Get.back(result: value),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue),
            SizedBox(width: 12.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Urbanist',
              ),
            ),
            const Spacer(),
            Icon(Icons.arrow_forward_ios, size: 16.sp, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }
}
