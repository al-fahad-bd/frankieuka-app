import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:frankieuka/app/modules/client/home/model/client_service_model.dart';
import 'package:frankieuka/app/routes/app_pages.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:geocoding/geocoding.dart';

class ArtistDetailsController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();

  /// Professional data (from ClientServiceModel -> Data)
  final Rxn<Data> professional = Rxn<Data>();
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;

  /// Professional ID from arguments
  String? professionalId;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>?;
    professionalId = args?['professionalId'];

    log('🎨 ArtistDetailsController initialized');
    log('👤 Professional ID: $professionalId');

    if (professionalId != null) {
      fetchProfessionalDetails();
    } else {
      errorMessage.value = 'Professional ID not provided';
      isLoading.value = false;
    }
  }

  /// Fetch professional details from API
  Future<void> fetchProfessionalDetails() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      log('📡 Fetching professional details for ID: $professionalId');

      final response = await _networkCaller.getRequest(
        url: '${Urls.baseUrl}/professionals/$professionalId',
      );

      log('📊 Response success: ${response.isSuccess}');

      if (response.isSuccess && response.responseData != null) {
        // API response: { "data": { "profile": { ... } } }
        final rawData = response.responseData!['data']['profile'];
        professional.value = Data.fromJson(rawData);
        log('✅ Professional: ${professional.value?.user?.name}');
        log('✅ Services: ${professional.value?.services?.length}');
        log('✅ Media: ${professional.value?.media?.length}');
      } else {
        errorMessage.value = response.errorMessage;
        log('❌ API Error: ${errorMessage.value}');
      }
    } catch (e, stackTrace) {
      errorMessage.value = 'An unexpected error occurred';
      log('❌ Unexpected Error: $e');
      log('Stack trace: $stackTrace');
    } finally {
      isLoading.value = false;
    }
  }

  /// Refresh
  Future<void> refreshProfessionalDetails() async {
    await fetchProfessionalDetails();
  }

  // ── Convenience getters ──────────────────────────────────────────────────

  /// Artist's display name
  String get artistName => professional.value?.user?.name ?? 'Unknown Artist';

  /// Artist's profile image URL
  String? get artistProfileImage => professional.value?.user?.profileImage;

  /// Formatted specialization string
  String get formattedSpecialization {
    final specs = professional.value?.specialization ?? [];
    if (specs.isEmpty) return 'No specialization';
    return specs
        .take(2)
        .map((s) {
          return s
              .split('_')
              .map((w) {
                if (w.isEmpty) return w;
                return w[0].toUpperCase() + w.substring(1).toLowerCase();
              })
              .join(' ');
        })
        .join(', ');
  }

  /// Rating as double
  double get artistRating => (professional.value?.rating ?? 0).toDouble();

  /// Total reviews count
  int get totalReviews => professional.value?.totalReviews ?? 0;

  /// Bio text
  String get bio => professional.value?.bio ?? 'No bio available.';

  /// Experience string
  String get experienceText {
    final exp = professional.value?.experience;
    if (exp == null) return 'N/A';
    return '$exp+ Years';
  }

  /// Working hours string
  String get workingHours {
    final start = professional.value?.startTime;
    final end = professional.value?.endTime;
    if (start == null && end == null) return 'N/A';
    return '${start ?? '?'} – ${end ?? '?'}';
  }

  /// Working days formatted
  String get workingDaysText {
    final days = professional.value?.workingDays ?? [];
    if (days.isEmpty) return 'N/A';
    return days.map((d) => d.substring(0, 3)).join(', ');
  }

  /// Services list
  List<Services> get services => professional.value?.services ?? [];

  /// Media/portfolio list
  List<Media> get mediaList => professional.value?.media ?? [];

  /// Total price of all services
  String get totalArtistPrice =>
      (professional.value?.totalPrice ?? 0).toString();

  // ── Tab bar ──────────────────────────────────────────────────────────────
  RxInt selectedTabIndex = 0.obs;

  final List<String> tabs = [
    "Services",
    "Map",
    "Portfolios",
    "Reviews",
    "About",
  ];

  void updateSelectedTabIndex(int index) {
    selectedTabIndex.value = index;
  }

  // ── Service selection ────────────────────────────────────────────────────
  final RxList<String> selectedServiceIds = <String>[].obs;

  void toggleService(String? id) {
    if (id == null) return;
    if (selectedServiceIds.contains(id)) {
      selectedServiceIds.remove(id);
    } else {
      selectedServiceIds.add(id);
    }
  }

  /// List of actual selected service objects
  List<Services> get selectedServices {
    return services.where((s) => selectedServiceIds.contains(s.id)).toList();
  }

  /// Total price of selected services
  int get totalPriceOfSelectedServices {
    return selectedServices.fold(0, (sum, s) => sum + (s.price ?? 0));
  }

  // ── Service-at-home type ─────────────────────────────────────────────────
  final selectedServiceType = 'visit'.obs; // Default to visit
  final addressController = TextEditingController();
  final notesController = TextEditingController();

  void updateServiceType(String type) => selectedServiceType.value = type;

  // ── Booking submission ───────────────────────────────────────────────────
  Future<void> submitBooking() async {
    if (selectedServiceIds.isEmpty) {
      Get.snackbar('Error', 'Please select at least one service');
      return;
    }

    if (selectedDate.value == null) {
      Get.snackbar('Error', 'Please select a date');
      return;
    }

    if (selectedTime.value == null) {
      Get.snackbar('Error', 'Please select a time');
      return;
    }

    if (selectedServiceType.value == 'home' && addressController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter your address for home service');
      return;
    }

    try {
      isLoading.value = true;

      // Format scheduledAt: Combine date and time
      // Assume selectedTime is like "10:00 am"
      final timeStr = selectedTime.value!;
      final date = selectedDate.value!;

      // Rough parsing for now - we can improve this if needed
      final isPm = timeStr.toLowerCase().contains('pm');
      final timeParts = timeStr.split(' ')[0].split(':');
      int hour = int.parse(timeParts[0]);
      int minute = int.parse(timeParts[1]);

      if (isPm && hour < 12) hour += 12;
      if (!isPm && hour == 12) hour = 0;

      final scheduledAt = DateTime(
        date.year,
        date.month,
        date.day,
        hour,
        minute,
      ).toUtc().toIso8601String();

      final isHome = selectedServiceType.value == 'home';

      double lat = 23.8103; // Default fallback
      double lng = 90.4125;

      if (isHome && addressController.text.isNotEmpty) {
        try {
          List<Location> locations = await locationFromAddress(
            addressController.text,
          );
          if (locations.isNotEmpty) {
            lat = locations.first.latitude;
            lng = locations.first.longitude;
            log('📍 Geolocated: $lat, $lng');
          }
        } catch (e) {
          log(
            '⚠️ Geocoding failed for address "${addressController.text}": $e',
          );
        }
      }

      final body = {
        "professionalId":
            professional.value?.userId, // As per user's professionalId = userId
        "services": selectedServiceIds.map((id) => {"serviceId": id}).toList(),
        "scheduledAt": scheduledAt,
        "locationType": isHome ? "CLIENT_LOCATION" : "MY_STUDIO",
        "location": {
          "latitude": lat,
          "longitude": lng,
          "address": addressController.text.isEmpty
              ? "Default Address"
              : addressController.text,
          "city": isHome ? "" : "Dhaka",
          "state": isHome ? "" : "Dhaka",
          "country": isHome ? "" : "Bangladesh",
        },
        "notes": notesController.text,
        "currency": "USD",
      };

      log('📡 Submitting booking: $body');

      final response = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.postBooking}',
        body: body,
      );

      if (response.isSuccess) {
        log('✅ Booking successful');
        Get.snackbar('Success', 'Booking placed successfully');
        // Navigate or Clear form
        Get.offAllNamed(Routes.PARENT_SCREEN); // Or some success screen
      } else {
        log('❌ Booking failed: ${response.errorMessage}');
        Get.snackbar('Error', response.errorMessage);
      }
    } catch (e) {
      log('❌ Unexpected Error during booking: $e');
      Get.snackbar('Error', 'An unexpected error occurred');
    } finally {
      isLoading.value = false;
    }
  }

  // ── Date & time picker ───────────────────────────────────────────────────
  Rx<DateTime?> selectedDate = Rx<DateTime?>(null);
  Rx<String?> selectedTime = Rx<String?>(null);
  Rx<DateTime> currentMonth = DateTime.now().obs;

  final RxList<String> timeSlots = RxList<String>([
    '10:00 am',
    '11:00 am',
    '12:00 am',
    '01:00 pm',
    '02:00 pm',
    '03:00 pm',
    '04:00 pm',
    '05:00 pm',
    '06:00 pm',
    '07:00 pm',
    '08:00 pm',
    '09:00 pm',
  ]);

  void selectDate(DateTime date) => selectedDate.value = date;

  void selectTime(String time) => selectedTime.value = time;

  void changeMonth(int monthOffset) {
    currentMonth.value = DateTime(
      currentMonth.value.year,
      currentMonth.value.month + monthOffset,
    );
  }

  String getFormattedDate() {
    if (selectedDate.value == null) return 'dd/mm/yy';
    return DateFormat('dd/MM/yy').format(selectedDate.value!);
  }

  String getFormattedTime() => selectedTime.value ?? '11:00 pm';
}
