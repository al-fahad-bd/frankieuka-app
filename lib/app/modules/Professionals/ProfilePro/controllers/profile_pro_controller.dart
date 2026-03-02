import 'dart:developer';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:frankieuka/core/constants/api_fields.dart';
import 'package:frankieuka/app/modules/Professionals/homeScreen/controllers/home_screen_controller.dart';
import 'package:frankieuka/app/modules/Professionals/homeScreen/model/get_my_profile.dart';
import 'package:frankieuka/core/services/api_services/shared_preferences_helper.dart';
import 'package:frankieuka/core/services/theme_service.dart';
import 'package:get/get.dart';
import '../../../../routes/app_pages.dart';

class ProfileProController extends GetxController {
  final ThemeService _themeService = ThemeService();
  final HomeScreenController _homeController = Get.find<HomeScreenController>();

  var selectedTab = 0.obs;
  late var isDarkMode = _themeService.isDarkMode.obs;

  final NetworkCaller _networkCaller = NetworkCaller();
  final ImagePicker _picker = ImagePicker();
  Rx<File?> selectedImage = Rx<File?>(null);

  Rxn<GetMyProfile> get myProfile => _homeController.myProfile;
  RxBool get isLoading => _homeController.isLoading;

  void switchTab(int index) {
    selectedTab.value = index;
  }

  void toggleTheme(bool value) {
    if (isDarkMode.value != value) {
      _themeService.switchTheme();
      isDarkMode.value = value;
    }
  }

  Future<void> logout() async {
    await SharedPreferencesHelper.logout();
    Get.offAllNamed(Routes.SIGN_IN);
  }

  // ============================
  // Update Profile
  // ============================
  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      selectedImage.value = File(image.path);
      // Optional: Auto upload on pick
      await updateProfileImage();
    }
  }

  /// protfulio image update
 

  Future<void> updateProfileImage() async {
    if (selectedImage.value == null) return;
    isLoading.value = true;

    try {
      final imageUrl = await _uploadSingleFile(selectedImage.value!);
      if (imageUrl != null) {
        await updateProfile({ApiFields.image: imageUrl});
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to upload image');
      log('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile(Map<String, dynamic> body) async {
    final id = myProfile.value?.data?.id;
    if (id == null) {
      Get.snackbar('Error', 'User ID not found');
      return;
    }

    isLoading.value = true;
    try {
      // URL format: /users/:id
      final url = '${Urls.baseUrl}/users/$id';

      final response = await _networkCaller.putRequest(url: url, body: body);

      if (response.isSuccess) {
        Get.snackbar('Success', 'Profile updated successfully');
        // Refresh profile data
        await _homeController.fetchMyProfile();
      } else {
        Get.snackbar('Error', response.errorMessage);
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  Future<String?> _uploadSingleFile(File file) async {
    try {
      final response = await _networkCaller.multipartRequest(
        url: '${Urls.baseUrl}${Urls.uploadImage}',
        filePath: file.path,
        fieldName: ApiFields.file,
      );

      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;
        if (responseData['success'] == true) {
          final data = responseData['data'];
          if (data is String) return data;
          if (data is Map) {
            return (data['profileImage'] ??
                    data['mediaUrl'] ??
                    data['imageUrl'] ??
                    data['url'] ??
                    data['image'] ??
                    data['path'])
                ?.toString();
          }
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
