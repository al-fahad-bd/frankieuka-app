import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart' as dio_lib;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:frankieuka/app/modules/profile_setup/controllers/profile_setup_controller.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/services/api_services/api_service.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/services/api_services/api_exception.dart';
import '../../../../core/constants/api_fields.dart';
import '../../../routes/app_pages.dart';


class UploadCertificatePorfolioController extends GetxController {
  final ApiService _apiService = ApiService();
  var uploadedFiles = <File>[].obs;
  var isUploading = false.obs;

  final ImagePicker _imagePicker = ImagePicker();

  Future<void> submitPortfolio() async {
    if (uploadedFiles.isEmpty) {
      Get.snackbar('Notice', 'Please upload at least one certificate or skip.',
          colorText: AppColors.white);
      return;
    }

    isUploading.value = true;
    try {
      final setupController = Get.find<ProfileSetupController>();

      // 1. Upload files sequentially to the /single endpoint
      List<String> mediaUrlsList = [];
      
      for (var file in uploadedFiles) {
        if (kDebugMode) {
          print("===== UPLOADING FILE: ${file.path.split('/').last} =====");
        }

        try {
          final uploadResponse = await _apiService.retry(() async {
            final formData = dio_lib.FormData.fromMap({
              ApiFields.file: await dio_lib.MultipartFile.fromFile(
                file.path,
                filename: file.path.split('/').last,
              ),
            });
            return await _apiService.post<Map<String, dynamic>>(
              path: Urls.uploadImage,
              data: formData,
            );
          });

          if (kDebugMode) {
            print("===== UPLOAD RESPONSE =====\n${jsonEncode(uploadResponse)}");
          }

          if (uploadResponse?['success'] == true) {
            final data = uploadResponse?['data'];
            if (data is String) {
              mediaUrlsList.add(data);
            } else if (data is Map) {
              final url = data['imageUrl'] ?? data['url'] ?? data['data'] ?? data['image'];
              if (url != null) mediaUrlsList.add(url.toString());
            }
          }
        } catch (e) {
          if (kDebugMode) {
            print("Error uploading individual file: $e");
          }
        }
      }

      if (mediaUrlsList.isEmpty && uploadedFiles.isNotEmpty) {
        Get.snackbar('Error', 'Failed to upload files. Please check the network.', colorText: AppColors.white);
        return;
      }

      // 2. Hit Profile Update API
      final Map<String, dynamic> requestBody = {
        ApiFields.startTime: setupController.startTimeController.text.trim().isEmpty 
            ? "10:00 AM" 
            : setupController.startTimeController.text,
        ApiFields.endTime: setupController.endTimeController.text.trim().isEmpty 
            ? "11:00 PM" 
            : setupController.endTimeController.text,
        ApiFields.media: mediaUrlsList.map((url) => {ApiFields.mediaUrl: url}).toList(),
      };

      print("\n\n===== PORTFOLIO UPDATE REQUEST =====\n${jsonEncode(requestBody)}");

      final response = await _apiService.put<Map<String, dynamic>>(
        path: Urls.updateProfile,
        data: requestBody,
      );

      print("\n\n===== PORTFOLIO UPDATE RESPONSE =====\n${jsonEncode(response)}");

      if (response?['success'] == true) {
        Get.snackbar('Success', 'Profile setup completed!', colorText: AppColors.white);
        Get.offAllNamed(Routes.PARENT_SCREEN);
      } else {
        Get.snackbar('Error', response?['message'] ?? 'Failed to update profile',
            colorText: AppColors.white);
      }
    } on ApiException catch (e) {
      print('API Error: ${e.message} | Data: ${e.data}');
      Get.snackbar('Error', e.message, colorText: AppColors.white);
    } catch (e) {
      print('Unexpected error: $e');
      Get.snackbar('Error', 'Something went wrong. Please try again later',
          colorText: AppColors.white);
    } finally {
      isUploading.value = false;
    }
  }

  bool isValidImage(File file) {
    final sizeInMB = file.lengthSync() / (1024 * 1024);
    final ext = file.path.split('.').last.toLowerCase();

    return sizeInMB <= 5 && ['jpg', 'jpeg', 'png', 'webp', 'pdf'].contains(ext);
  }

  Future<void> uploadIndividualFile(File file) async {
    if (!isValidImage(file)) {
      Get.snackbar('Invalid File', 'File must be under 5MB and a valid image/PDF format.',
          colorText: Colors.white, backgroundColor: Colors.red);
      uploadedFiles.remove(file);
      return;
    }

    try {
      if (kDebugMode) {
        print("\n\n===== UPLOADING PICKED FILE: ${file.path.split('/').last} =====");
      }

        final response = await _apiService.retry(() async {
          final formData = dio_lib.FormData.fromMap({
            ApiFields.file: await dio_lib.MultipartFile.fromFile(file.path,
                filename: file.path.split('/').last)
          });
          return await _apiService.post<Map<String, dynamic>>(
            path: Urls.uploadImage,
            data: formData,
          );
        });

      if (kDebugMode) {
        print("\n\n===== UPLOAD RESPONSE FOR PICKED FILE =====");
        print(json.encode(response));
      }

      if (response?['success'] == true) {
        final data = response?['data'];
        final url = data is Map ? (data['imageUrl'] ?? data['url']) : data;
        if (kDebugMode) {
          print("Image URL: $url");
        }
      } else {
        throw Exception(response?['message'] ?? "Upload failed");
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error uploading picked file: $e');
      }
      Get.snackbar('Upload Failed', 'Failed to upload ${file.path.split('/').last}. Please try again.',
          colorText: Colors.white, backgroundColor: Colors.red);
      uploadedFiles.remove(file);
    }
  }

  Future<void> pickImageFromGallery() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image != null) {
        final file = File(image.path);
        uploadedFiles.add(file);
        await uploadIndividualFile(file); // Immediately upload and print URL
        
        Get.snackbar(
          'Success',
          'Certificate added successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFFD4A574),
          colorText: const Color(0xFF0A1628),
          duration: const Duration(seconds: 2),
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to pick image: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> pickImageFromCamera() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );

      if (image != null) {
        final file = File(image.path);
        uploadedFiles.add(file);
        await uploadIndividualFile(file); // Immediately upload and print URL

        Get.snackbar(
          'Success',
          'Certificate added successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFFD4A574),
          colorText: const Color(0xFF0A1628),
          duration: const Duration(seconds: 2),
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to capture image: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> pickFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
        allowMultiple: false,
      );

      if (result != null) {
        final file = File(result.files.single.path!);
        uploadedFiles.add(file);
        await uploadIndividualFile(file); // Immediately upload and print URL

        Get.snackbar(
          'Success',
          'File added successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFFD4A574),
          colorText: const Color(0xFF0A1628),
          duration: const Duration(seconds: 2),
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to pick file: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void showUploadOptions() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1A2940),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFF4A5A70),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Upload Certificate',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              _buildOptionTile(
                icon: Icons.photo_library,
                title: 'Choose from Gallery',
                onTap: () {
                  Get.back();
                  pickImageFromGallery();
                },
              ),
              const SizedBox(height: 12),
              _buildOptionTile(
                icon: Icons.camera_alt,
                title: 'Take Photo',
                onTap: () {
                  Get.back();
                  pickImageFromCamera();
                },
              ),
              const SizedBox(height: 12),
              _buildOptionTile(
                icon: Icons.insert_drive_file,
                title: 'Choose File (PDF/JPG)',
                onTap: () {
                  Get.back();
                  pickFile();
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
      isDismissible: true,
      enableDrag: true,
    );
  }

  Widget _buildOptionTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF0A1628),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: const Color(0xFFD4A574),
              size: 24,
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void removeFile(int index) {
    uploadedFiles.removeAt(index);
  }

  bool get hasUploadedFiles => uploadedFiles.isNotEmpty;

  void continueToNext() {
    if (hasUploadedFiles) {
      print('Continuing with ${uploadedFiles.length} files');
      // Navigate to next screen
      Get.snackbar(
        'Success',
        'Processing ${uploadedFiles.length} certificates',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFD4A574),
        colorText: const Color(0xFF0A1628),
      );
    } else {
      Get.snackbar(
        'Notice',
        'No certificates uploaded yet',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF4A5A70),
        colorText: Colors.white,
      );
    }
  }

  void skip() {
    if (kDebugMode) {
      print('Skipping certificate upload');
    }
    // Navigate to next screen
    Get.snackbar(
      'Skipped',
      'You can upload certificates later',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF4A5A70),
      colorText: Colors.white,
    );
  }
}