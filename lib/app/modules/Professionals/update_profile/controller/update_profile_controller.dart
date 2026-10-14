import 'package:flutter/material.dart';
import 'package:lavishly/core/constants/app_icons.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:lavishly/app/modules/Professionals/update_profile/screen/new_expertise_screen.dart';
import 'package:lavishly/app/modules/Professionals/update_profile/screen/new_working_days_screen.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';
import 'package:lavishly/core/constants/api_fields.dart';
import 'package:lavishly/app/modules/Professionals/homeScreen/controllers/home_screen_controller.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:lavishly/core/utils/location_helper.dart';

import 'package:lavishly/app/modules/Professionals/homeScreen/model/get_my_profile.dart';

class ExpertiseItem {
  final String title;
  final String icon;
  final String apiValue;
  bool isSelected;

  ExpertiseItem({
    required this.title,
    required this.icon,
    required this.apiValue,
    this.isSelected = false,
  });
}

class UpdateProfileController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();

  // --------- 1. Basic Info State ---------
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController experienceController = TextEditingController();
  final TextEditingController bioController = TextEditingController();

  final RxBool isPasswordHidden = true.obs;
  final RxBool isConfirmPasswordHidden = true.obs;
  final RxBool isLoading = false.obs;
  final RxBool isProfileLoading = false.obs;
  final RxBool isLocationLoading = false.obs;
  final RxDouble latitude = 23.8103.obs; // Default fallback
  final RxDouble longitude = 90.4125.obs; // Default fallback

  final Rx<File?> selectedImage = Rx<File?>(null);
  final RxString existingProfileImageUrl = ''.obs;
  bool _hasFetchedFromApi = false;

  @override
  void onInit() {
    super.onInit();
    loadProfileDataIfNeeded();
  }

  void loadProfileDataIfNeeded() {
    if (Get.isRegistered<HomeScreenController>()) {
      final cached = Get.find<HomeScreenController>().myProfile.value?.data;
      if (cached != null) {
        _populateProfileData(cached);
      }
    }
    if (!isProfileLoading.value && !_hasFetchedFromApi) {
      fetchProfile();
    }
  }

  String _formatDobFromBackend(String? backendDob) {
    if (backendDob == null || backendDob.isEmpty) return '';
    try {
      DateTime parsedDate = DateTime.parse(backendDob);
      String day = parsedDate.day.toString().padLeft(2, '0');
      String month = parsedDate.month.toString().padLeft(2, '0');
      String year = parsedDate.year.toString();
      return "$day/$month/$year";
    } catch (e) {
      if (backendDob.contains('-')) {
        List<String> parts = backendDob.split('T')[0].split('-');
        if (parts.length == 3 && parts[0].length == 4) {
          return "${parts[2]}/${parts[1]}/${parts[0]}";
        }
      }
      return backendDob;
    }
  }

  String _normalizeTime(String rawTime) {
    final trimmed = rawTime.trim();
    if (trimmed.isEmpty) return '10:00 am';
    final options = generatePmTimeOptions();
    for (final opt in options) {
      if (opt.toLowerCase() == trimmed.toLowerCase()) {
        return opt;
      }
    }
    for (final opt in options) {
      final cleanOpt = opt.replaceAll(RegExp(r'\s*[a-zA-Z]+'), '').trim();
      final cleanRaw = trimmed.replaceAll(RegExp(r'\s*[a-zA-Z]+'), '').trim();
      if (cleanOpt == cleanRaw || '0$cleanOpt' == cleanRaw || cleanOpt == '0$cleanRaw') {
        return opt;
      }
    }
    return trimmed.toLowerCase();
  }

  void _populateProfileData(Data data) {
    if (data.name != null && data.name!.isNotEmpty) {
      nameController.text = data.name!;
    }
    if (data.phone != null && data.phone!.isNotEmpty) {
      phoneController.text = data.phone!;
    }
    if (data.dateOfBirth != null && data.dateOfBirth!.isNotEmpty) {
      dobController.text = _formatDobFromBackend(data.dateOfBirth);
    }
    if (data.gender != null && data.gender!.isNotEmpty) {
      genderController.text = data.gender!;
    }
    if (data.profileImage != null && data.profileImage!.isNotEmpty) {
      existingProfileImageUrl.value = data.profileImage!;
    }
    if (data.location != null) {
      if (data.location?.address != null && data.location!.address!.isNotEmpty) {
        addressController.text = data.location!.address!;
      }
      if (data.location?.latitude != null && data.location!.latitude != 0.0) {
        latitude.value = data.location!.latitude!;
      }
      if (data.location?.longitude != null && data.location!.longitude != 0.0) {
        longitude.value = data.location!.longitude!;
      }
    }
    if (data.professionalProfile != null) {
      final prof = data.professionalProfile!;
      if (prof.experience != null) {
        experienceController.text = prof.experience.toString();
      }
      if (prof.bio != null && prof.bio!.isNotEmpty) {
        bioController.text = prof.bio!;
      }
      if (prof.specialization != null && prof.specialization!.isNotEmpty) {
        selectedIndexes.clear();
        final serverSpecs = prof.specialization!
            .map((s) => s.toUpperCase().trim())
            .toSet();
        for (int i = 0; i < expertiseItems.length; i++) {
          if (serverSpecs.contains(expertiseItems[i].apiValue.toUpperCase())) {
            selectedIndexes.add(i);
            expertiseItems[i].isSelected = true;
          } else {
            expertiseItems[i].isSelected = false;
          }
        }
      }
      if (prof.workingDays != null && prof.workingDays!.isNotEmpty) {
        selectedDays.clear();
        for (final rawDay in prof.workingDays!) {
          String? matchedDay;
          for (final d in daysOfWeek) {
            if (d.toLowerCase() == rawDay.trim().toLowerCase()) {
              matchedDay = d;
              break;
            }
          }
          selectedDays.add(matchedDay ?? rawDay);
        }
      }
      if (prof.startTime != null && prof.startTime!.isNotEmpty) {
        startTime.value = _normalizeTime(prof.startTime!);
      }
      if (prof.endTime != null && prof.endTime!.isNotEmpty) {
        endTime.value = _normalizeTime(prof.endTime!);
      }
    }
  }

  Future<void> fetchProfile() async {
    isProfileLoading.value = true;
    try {
      final response = await _networkCaller.getRequest(
        url: '${Urls.baseUrl}${Urls.getProfile}',
      );
      if (response.isSuccess && response.responseData != null) {
        _hasFetchedFromApi = true;
        final profileModel = GetMyProfile.fromJson(response.responseData!);
        if (profileModel.data != null) {
          _populateProfileData(profileModel.data!);
          if (Get.isRegistered<HomeScreenController>()) {
            Get.find<HomeScreenController>().myProfile.value = profileModel;
          }
        }
      }
    } catch (e) {
      debugPrint('Error fetching profile in UpdateProfileController: $e');
    } finally {
      isProfileLoading.value = false;
    }
  }

  // --------- 2. Expertise State ---------
  final RxList<int> selectedIndexes = <int>[].obs;
  final List<ExpertiseItem> expertiseItems = [
    ExpertiseItem(
      title: 'Barbers',
      icon: AppIcons.hairCut,
      apiValue: 'BARBER',
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Hairstylists',
      icon: AppIcons.hairStyle,
      apiValue: 'HAIRSTYLIST',
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Nail Technicians',
      icon: AppIcons.nail,
      apiValue: 'NAIL_TECHNICIAN',
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Eyelash Specialists',
      icon: AppIcons.eyeLash,
      apiValue: 'EYELASH_SPECIALIST',
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Tattoo Artist',
      icon: AppIcons.tattoo,
      apiValue: 'TATTOO_ARTIST',
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Massage Experts',
      icon: AppIcons.massageExpert,
      apiValue: 'MASSAGE_EXPERT',
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Skincare',
      icon: AppIcons.skin,
      apiValue: 'SKINCARE',
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Therapists',
      icon: AppIcons.therapist,
      apiValue: 'THERAPIST',
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Hair transplant',
      icon: AppIcons.hairTransplant,
      apiValue: 'HAIR_TRANSPLANT',
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Makeup artist',
      icon: AppIcons.makeup,
      apiValue: 'MAKEUP_ARTIST',
      isSelected: false,
    ),
  ];

  // --------- 3. Working Days State ---------
  final List<String> daysOfWeek = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  final RxList<String> selectedDays = <String>[].obs;
  final RxString startTime = '10:00 am'.obs;
  final RxString endTime = '11:00 pm'.obs;

  // --------- 4. Portfolio/Certificates State ---------
  final RxList<File> uploadedFiles = <File>[].obs;
  final RxBool isUploading = false.obs;
  bool get hasUploadedFiles => uploadedFiles.isNotEmpty;

  // --------- 1. Basic Info Logic ---------
  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  Future<void> updateProfile() async {
    // Navigate to next screen, save actual upload processing for Final Step
    Get.to(() => NewExpertiseScreen());
  }

  Future<void> fetchCurrentLocation() async {
    try {
      isLocationLoading.value = true;
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar('Error', 'Location services are disabled.',
            backgroundColor: Colors.red, colorText: Colors.white);
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Get.snackbar('Error', 'Location permissions are denied',
              backgroundColor: Colors.red, colorText: Colors.white);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar('Error', 'Location permissions are permanently denied',
            backgroundColor: Colors.red, colorText: Colors.white);
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
          locationSettings:
              const LocationSettings(accuracy: LocationAccuracy.high));
      latitude.value = position.latitude;
      longitude.value = position.longitude;

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        String address = [
          place.street,
          place.subLocality,
          place.locality,
          place.subAdministrativeArea,
          place.administrativeArea,
          place.country
        ].where((e) => e != null && e.isNotEmpty).join(', ');
        addressController.text = address;
        Get.snackbar('Success', 'Location detected: ${place.locality}',
            backgroundColor: Colors.green, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to get location: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLocationLoading.value = false;
    }
  }

  // --------- Helper: Upload Image ---------
  Future<String?> _uploadSingleFile(File file) async {
    final response = await _networkCaller.multipartRequest(
      url: '${Urls.baseUrl}${Urls.uploadImage}',
      filePath: file.path,
      fieldName: ApiFields.file,
    );

    if (response.isSuccess && response.responseData != null) {
      final data = response.responseData!['data'];
      if (data is String) return data;
      if (data is Map) {
        return data['url']?.toString() ?? data['profileImage']?.toString();
      }
      return response.responseData!['data']?.toString();
    }
    return null;
  }

  // --------- 2. Expertise Logic ---------
  void toggleSelectedIndex(int index) {
    if (selectedIndexes.contains(index)) {
      selectedIndexes.remove(index);
    } else {
      selectedIndexes.add(index);
    }
  }

  Future<void> submitExpertise() async {
    // Validate if any expertise is selected (optional logic here)
    if (selectedIndexes.isEmpty) {
      Get.snackbar(
        'Selection Required',
        'Please select at least one expertise',
        colorText: Colors.white,
      );
      return;
    }
    // Route to Working Days
    Get.to(() => NewWorkingDaysScreen());
  }

  // --------- 3. Working Days Logic ---------
  bool isDaySelected(String day) => selectedDays.contains(day);

  void toggleDay(String day) {
    if (selectedDays.contains(day)) {
      selectedDays.remove(day);
    } else {
      selectedDays.add(day);
    }
  }

  void updateStartTime(String time) => startTime.value = time;
  void updateEndTime(String time) => endTime.value = time;

  List<String> generatePmTimeOptions() {
    return [
      '08:00 am',
      '09:00 am',
      '10:00 am',
      '11:00 am',
      '12:00 pm',
      '01:00 pm',
      '02:00 pm',
      '03:00 pm',
      '04:00 pm',
      '05:00 pm',
      '06:00 pm',
      '07:00 pm',
      '08:00 pm',
      '09:00 pm',
      '10:00 pm',
      '11:00 pm',
    ];
  }

  // Future<void> submitWorkingDays() async {
  //   // Route to Certificates
  //   Get.to(() => NewUpdateCertificateScreen());
  // }

  // --------- 4. Portfolio/Certificates Logic ---------
  void removeFile(int index) {
    uploadedFiles.removeAt(index);
  }

  Future<void> showUploadOptions() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      uploadedFiles.add(File(image.path));
    }
  }

  Future<void> submitWorkingDays() async {
    if (isUploading.value) return;
    isUploading.value = true;

    try {
      // 1. Upload Profile Image
      String? profileImageUrl;
      if (selectedImage.value != null) {
        profileImageUrl = await _uploadSingleFile(selectedImage.value!);
      } else if (existingProfileImageUrl.value.isNotEmpty) {
        profileImageUrl = existingProfileImageUrl.value;
      }

      // 2. Upload Portfolio Media
      List<Map<String, String>> mediaPayload = [];
      for (var file in uploadedFiles) {
        final uploadedUrl = await _uploadSingleFile(file);
        if (uploadedUrl != null) {
          mediaPayload.add({ApiFields.mediaUrl: uploadedUrl});
        }
      }

      // 3. Map specializations
      List<String> specializations = selectedIndexes.map((index) {
        return expertiseItems[index].apiValue;
      }).toList();

      // 4. Construct Location
      Map<String, dynamic> locationData;
      if (addressController.text.trim().isNotEmpty) {
        locationData = await LocationHelper.geocodeAddress(addressController.text.trim());
        if (latitude.value != 0.0 && longitude.value != 0.0) {
          locationData["latitude"] = latitude.value;
          locationData["longitude"] = longitude.value;
        }
      } else {
        locationData = {
          "latitude": latitude.value != 0.0 ? latitude.value : null,
          "longitude": longitude.value != 0.0 ? longitude.value : null,
          "address": "",
          "city": null,
          "state": null,
          "country": null,
        };
      }

      // Format date of birth to YYYY-MM-DD for Backend
      String formattedDob = dobController.text;
      if (formattedDob.isNotEmpty && formattedDob.contains('/')) {
        try {
          List<String> parts = formattedDob.split('/');
          if (parts.length == 3) {
            // Converts "DD/MM/YYYY" to "YYYY-MM-DD"
            formattedDob = "${parts[2]}-${parts[1]}-${parts[0]}";
          }
        } catch (e) {
          // Fallback if parsing fails
        }
      }

      // 5. Build Aggregated Payload
      final Map<String, dynamic> body = {
        if (nameController.text.isNotEmpty) ApiFields.name: nameController.text,
        if (phoneController.text.isNotEmpty)
          ApiFields.phone: phoneController.text,
        if (formattedDob.isNotEmpty) ApiFields.dateOfBirth: formattedDob,
        if (genderController.text.isNotEmpty)
          ApiFields.gender: genderController.text,
        ApiFields.location: locationData,
        if (profileImageUrl != null) ApiFields.image: profileImageUrl,
        ApiFields.specialization: specializations,
        ApiFields.workingDays: selectedDays.toList(),
        ApiFields.startTime: startTime.value.toUpperCase(),
        ApiFields.endTime: endTime.value.toUpperCase(),
        if (bioController.text.isNotEmpty) ApiFields.bio: bioController.text,
        ApiFields.experience: int.tryParse(experienceController.text) ?? 5,
        ApiFields.media: mediaPayload,
      };

      // 6. Submit Final Update Profile Request
      final updateResponse = await _networkCaller.putRequest(
        url: '${Urls.baseUrl}${Urls.updateProfile}',
        body: body,
      );

      if (updateResponse.isSuccess) {
        // Fetch the updated profile to refresh the UI
        try {
          final homeController = Get.find<HomeScreenController>();
          await homeController.fetchMyProfile();
        } catch (e) {
          debugPrint('Error refreshing profile: $e');
        }

        // Pop the 3 edit profile screens to go back to the original screen
        int count = 0;
        Get.until((route) => count++ >= 3);

        // Show the success snackbar on the destination screen
        Get.snackbar(
          'Success',
          'Profile Updated Successfully!',
          colorText: Colors.white,
          backgroundColor: Colors.green,
          snackPosition: SnackPosition.TOP,
        );
      } else {
        Get.snackbar(
          'Update Failed',
          updateResponse.errorMessage,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An unexpected error occurred during profile update.',
        colorText: Colors.white,
      );
    } finally {
      isUploading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    dobController.dispose();
    genderController.dispose();
    addressController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    experienceController.dispose();
    bioController.dispose();
    super.onClose();
  }
}
