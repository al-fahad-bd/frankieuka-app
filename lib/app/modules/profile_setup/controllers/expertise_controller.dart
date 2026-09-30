import 'dart:convert';
import 'dart:developer';
import 'package:lavishly/app/modules/profile_setup/controllers/profile_setup_controller.dart';
import 'package:lavishly/app/routes/app_pages.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';
import 'package:lavishly/core/utils/utils.dart';
import 'package:get/get.dart';
import 'package:lavishly/core/constants/app_icons.dart';
import 'package:lavishly/core/constants/api_fields.dart';

class ExpertiseController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();
  final isLoading = false.obs;

  final RxInt selectedIndex = 0.obs;
  final RxList<int> selectedIndexes = <int>[].obs;

  static const Map<String, String> expertiseMapping = {
    'Barbers': 'BARBER',
    'Hairstylists': 'HAIRSTYLIST',
    'Nail Technicians': 'NAIL_TECHNICIAN',
    'Eyelash Specialists': 'EYELASH_SPECIALIST',
    'Tattoo Artist': 'TATTOO_ARTIST',
    'Massage Experts': 'MASSAGE_EXPERT',
    'Skincare': 'SKINCARE',
    'Therapists': 'THERAPIST',
    'Hair transplant': 'HAIR_TRANSPLANT',
    'Makeup artist': 'MAKEUP_ARTIST',
  };

  Future<void> submitExpertise() async {
    if (selectedIndexes.isEmpty) {
      Utils.showInfoSnackBar(
        title: 'Selection Required',
        message: 'Please select at least one expertise',
      );
      return;
    }

    isLoading.value = true;
    try {
      final setupController = Get.find<ProfileSetupController>();

      final List<String> specializations = selectedIndexes
          .map(
            (index) =>
                expertiseMapping[expertiseItems[index].title] ??
                expertiseItems[index].title.toUpperCase(),
          )
          .toList();

      final Map<String, dynamic> requestBody = {
        ApiFields.specialization: specializations,
        ApiFields.startTime:
            setupController.startTimeController.text.trim().isEmpty
            ? "10:00 AM"
            : setupController.startTimeController.text,
        ApiFields.endTime: setupController.endTimeController.text.trim().isEmpty
            ? "11:00 PM"
            : setupController.endTimeController.text,
      };

      log(
        "\n\n===== EXPERTISE UPDATE REQUEST =====\n${jsonEncode(requestBody)}",
      );

      final response = await _networkCaller.putRequest(
        url: '${Urls.baseUrl}${Urls.updateProfile}',
        body: requestBody,
      );

      log(
        "\n\n===== EXPERTISE UPDATE RESPONSE =====\n${jsonEncode(response.responseData)}",
      );

      if (response.isSuccess && response.responseData != null) {
        final responseData = response.responseData!;
        if (responseData['success'] == true) {
          Get.toNamed(Routes.WORKING_TIME);
        } else {
          Utils.showErrorSnackBar(
            title: 'Error',
            message: responseData['message'] ?? 'Failed to update expertise',
          );
        }
      } else {
        Utils.showErrorSnackBar(
          title: 'Error',
          message: response.errorMessage,
        );
      }
    } catch (e) {
      log('Unexpected error: $e');
      Utils.showErrorSnackBar(
        title: 'Error',
        message: 'Something went wrong. Please try again later',
      );
    } finally {
      isLoading.value = false;
    }
  }

  void toggleSelectedIndex(int index) {
    if (selectedIndexes.contains(index)) {
      selectedIndexes.remove(index);
    } else {
      selectedIndexes.add(index);
    }
  }

  void changeSelectedIndex(int index) {
    selectedIndex.value = index;
  }

  final List<ExpertiseItem> expertiseItems = [
    ExpertiseItem(title: 'Barbers', icon: AppIcons.hairCut, isSelected: false),
    ExpertiseItem(
      title: 'Hairstylists',
      icon: AppIcons.hairStyle,
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Nail Technicians',
      icon: AppIcons.nail,
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Eyelash Specialists',
      icon: AppIcons.eyeLash,
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Tattoo Artist',
      icon: AppIcons.tattoo,
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Massage Experts',
      icon: AppIcons.massageExpert,
      isSelected: false,
    ),
    ExpertiseItem(title: 'Skincare', icon: AppIcons.skin, isSelected: false),
    ExpertiseItem(
      title: 'Therapists',
      icon: AppIcons.therapist,
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Hair transplant',
      icon: AppIcons.hairTransplant,
      isSelected: false,
    ),
    ExpertiseItem(
      title: 'Makeup artist',
      icon: AppIcons.makeup,
      isSelected: false,
    ),
  ];
}

class ExpertiseItem {
  final String title;
  final String icon;
  bool isSelected;

  ExpertiseItem({
    required this.title,
    required this.icon,
    this.isSelected = false,
  });
}

class IconData {}
