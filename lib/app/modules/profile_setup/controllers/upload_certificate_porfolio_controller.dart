import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/app/modules/profile_setup/controllers/profile_setup_controller.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lavishly/core/utils/utils.dart';
import '../../../../core/constants/api_fields.dart';
import '../../../routes/app_pages.dart';

class UploadCertificatePorfolioController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();
  var uploadedFiles = <File>[].obs;
  var isUploading = false.obs;

  final ImagePicker _imagePicker = ImagePicker();

  Future<void> submitPortfolio() async {
    if (uploadedFiles.isEmpty) {
      Utils.showInfoSnackBar(
        title: 'Notice',
        message: 'Please upload at least one certificate or skip.',
      );
      log('No certificates uploaded, prompting user to upload or skip');
      return;
    }

    isUploading.value = true;
    try {
      final setupController = Get.find<ProfileSetupController>();

      // 1. Upload files sequentially to the /single endpoint
      List<String> mediaUrlsList = [];

      for (var file in uploadedFiles) {
        if (kDebugMode) {
          log("===== UPLOADING FILE: ${file.path.split('/').last} =====");
        }

        try {
          final response = await _networkCaller.multipartRequest(
            url: '${Urls.baseUrl}${Urls.uploadImage}',
            filePath: file.path,
            fieldName: ApiFields.file,
          );

          if (kDebugMode) {
            log(
              "===== UPLOAD RESPONSE =====\n${jsonEncode(response.responseData)}",
            );
          }

          if (response.isSuccess && response.responseData != null) {
            final responseData = response.responseData!;
            if (responseData['success'] == true) {
              final data = responseData['data'];
              if (data is String) {
                mediaUrlsList.add(data);
              } else if (data is Map) {
                final url =
                    data['imageUrl'] ??
                    data['url'] ??
                    data['data'] ??
                    data['image'];
                if (url != null) mediaUrlsList.add(url.toString());
              }
            }
          }
        } catch (e) {
          if (kDebugMode) {
            log("Error uploading individual file: $e");
          }
        }
      }

      if (mediaUrlsList.isEmpty && uploadedFiles.isNotEmpty) {
        Utils.showErrorSnackBar(
          title: 'Error',
          message: 'Failed to upload files. Please check the network.',
        );
        log('All file uploads failed');
        return;
      }

      // 2. Hit Profile Update API
      final Map<String, dynamic> requestBody = {
        ApiFields.startTime:
            setupController.startTimeController.text.trim().isEmpty
            ? "10:00 AM"
            : setupController.startTimeController.text,
        ApiFields.endTime: setupController.endTimeController.text.trim().isEmpty
            ? "11:00 PM"
            : setupController.endTimeController.text,
        ApiFields.media: mediaUrlsList
            .map((url) => {ApiFields.mediaUrl: url})
            .toList(),
      };

      log(
        "\n\n===== PORTFOLIO UPDATE REQUEST =====\n${jsonEncode(requestBody)}",
      );

      final response = await _networkCaller.putRequest(
        url: '${Urls.baseUrl}${Urls.updateProfile}',
        body: requestBody,
      );

      log(
        "\n\n===== PORTFOLIO UPDATE RESPONSE =====\n${jsonEncode(response.responseData)}",
      );

      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;
        if (responseData['success'] == true) {
          Utils.showSuccessSnackBar(
            title: 'Success',
            message: 'Profile setup completed!',
          );
          log('Profile setup successful: ${response.responseData}');
          Get.offAllNamed(Routes.PARENT_SCREEN);
        } else {
          Utils.showErrorSnackBar(
            title: 'Error',
            message: responseData['message'] ?? 'Failed to update profile',
          );
          log(
            'Profile setup failed: ${responseData['message'] ?? 'Unknown error'}',
          );
        }
      } else {
        Utils.showErrorSnackBar(title: 'Error', message: response.errorMessage);
        log('Profile setup failed: ${response.errorMessage}');
      }
    } catch (e) {
      log('Unexpected error: $e');
      Utils.showErrorSnackBar(
        title: 'Error',
        message: 'Something went wrong. Please try again later',
      );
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
      Utils.showErrorSnackBar(
        title: 'Invalid File',
        message: 'File must be under 5MB and a valid image/PDF format.',
      );
      log('Invalid file skipped: ${file.path.split('/').last}');
      uploadedFiles.remove(file);
      return;
    }

    try {
      if (kDebugMode) {
        log(
          "\n\n===== UPLOADING PICKED FILE: ${file.path.split('/').last} =====",
        );
      }

      final response = await _networkCaller.multipartRequest(
        url: '${Urls.baseUrl}${Urls.uploadImage}',
        filePath: file.path,
        fieldName: ApiFields.file,
      );

      if (kDebugMode) {
        log("\n\n===== UPLOAD RESPONSE FOR PICKED FILE =====");
        log(json.encode(response.responseData));
      }

      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;
        if (responseData['success'] == true) {
          final data = responseData['data'];
          final url = data is Map ? (data['imageUrl'] ?? data['url']) : data;
          if (kDebugMode) {
            log("Image URL: $url");
          }
        } else {
          throw Exception(responseData['message'] ?? "Upload failed");
        }
      } else {
        throw Exception(response.errorMessage);
      }
    } catch (e) {
      if (kDebugMode) {
        log('Error uploading picked file: $e');
      }
      Utils.showErrorSnackBar(
        title: 'Upload Failed',
        message:
            'Failed to upload ${file.path.split('/').last}. Please try again.',
      );
      log('Error uploading file: ${file.path.split('/').last}, error: $e');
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

        Utils.showSuccessSnackBar(
          title: 'Success',
          message: 'Certificate added successfully',
        );
        log('Image picked from gallery: ${file.path.split('/').last}');
      }
    } catch (e) {
      Utils.showErrorSnackBar(
        title: 'Error',
        message: 'Failed to pick image: $e',
      );
      log('Error picking image from gallery: $e');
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

        Utils.showSuccessSnackBar(
          title: 'Success',
          message: 'Certificate added successfully',
        );
        log('Image captured from camera: ${file.path.split('/').last}');
      }
    } catch (e) {
      Utils.showErrorSnackBar(
        title: 'Error',
        message: 'Failed to capture image: $e',
      );
      log('Error picking image from camera: $e');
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

        Utils.showSuccessSnackBar(
          title: 'Success',
          message: 'File added successfully',
        );
        log('File picked: ${file.path.split('/').last}');
      }
    } catch (e) {
      Utils.showErrorSnackBar(
        title: 'Error',
        message: 'Failed to pick file: $e',
      );
      log('Error picking file: $e');
    }
  }

  void showUploadOptions() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Color(0xFFFFFFFF),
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
                  color: Colors.black87,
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
          color: const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFD4A574), width: 1.w),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFFD4A574), size: 24),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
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
      log('Continuing with ${uploadedFiles.length} files');
      // Navigate to next screen
      Utils.showSuccessSnackBar(
        title: 'Success',
        message: 'Processing ${uploadedFiles.length} certificates',
      );
      log('Continuing with ${uploadedFiles.length} files');
    } else {
      Utils.showInfoSnackBar(
        title: 'Notice',
        message: 'No certificates uploaded yet',
      );
      log('No certificates uploaded yet');
    }
  }

  void skip() {
    if (kDebugMode) {
      log('Skipping certificate upload');
    }
    // Navigate to next screen
    Utils.showInfoSnackBar(
      title: 'Skipped',
      message: 'You can upload certificates later',
    );
    log('User chose to skip certificate upload');
  }
}
