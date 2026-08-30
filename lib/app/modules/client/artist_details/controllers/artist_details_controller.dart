import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:lavishly/app/modules/client/home/model/client_service_model.dart'
    hide Location;
import 'package:lavishly/app/routes/app_pages.dart';
import 'package:lavishly/core/services/api_services/network_caller.dart';
import 'package:lavishly/core/urls/urls.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lavishly/app/modules/client/artist_details/model/review_model.dart'
    as rm;
import 'package:lavishly/core/utils/utils.dart';

class ArtistDetailsController extends GetxController {
  final NetworkCaller _networkCaller = NetworkCaller();

  /// Professional data (from ClientServiceModel -> Data)
  final Rxn<Data> professional = Rxn<Data>();
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;

  /// Review form data
  final RxDouble selectedReviewRating = 1.0.obs;
  final TextEditingController reviewCommentController = TextEditingController();
  final RxList<rm.Data> reviews = <rm.Data>[].obs;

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
      if (professionalId != null) fetchReviews();
    }
  }

  /// Fetch professional reviews from API
  Future<void> fetchReviews() async {
    try {
      log(
        '📡 Fetching reviews for professional user ID: ${professional.value?.userId}',
      );

      final userId = professional.value?.userId;
      if (userId == null) return;

      final response = await _networkCaller.getRequest(
        url: '${Urls.baseUrl}${Urls.reviewById.replaceAll('id', userId)}',
      );

      if (response.isSuccess && response.responseData != null) {
        final reviewModel = rm.ReviewModel.fromJson(response.responseData!);
        reviews.value = reviewModel.data ?? [];
        log('✅ Reviews fetched: ${reviews.length}');
      } else {
        log('❌ Reviews API Error: ${response.errorMessage}');
      }
    } catch (e) {
      log('❌ Unexpected Error fetching reviews: $e');
    }
  }

  /// Refresh
  Future<void> refreshProfessionalDetails() async {
    await fetchProfessionalDetails();
  }

  // ── Convenience getters ──────────────────────────────────────────────────

  /// Artist's phone number
  String get artistPhone => professional.value?.user?.phone ?? 'N/A';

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
  int get totalReviews => (professional.value?.totalReviews ?? 0).toInt();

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

  /// Artist's currency
  String? get artistCurrency {
    if (services.isEmpty) return null;
    return services.first.currency;
  }

  /// Map of star ratings to percentages (0.0 to 1.0)
  Map<int, double> get ratingDistribution {
    final Map<int, double> distribution = {5: 0, 4: 0, 3: 0, 2: 0, 1: 0};
    if (reviews.isEmpty) return distribution;

    final Map<int, int> counts = {5: 0, 4: 0, 3: 0, 2: 0, 1: 0};
    for (var r in reviews) {
      final int rating = (r.rating ?? 0).toInt().clamp(1, 5);
      counts[rating] = (counts[rating] ?? 0) + 1;
    }

    final int total = reviews.length;
    counts.forEach((key, value) {
      distribution[key] = value / total;
    });

    return distribution;
  }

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
  num get totalPriceOfSelectedServices {
    return selectedServices.fold(0.0, (sum, s) => sum + (s.price ?? 0));
  }

  // ── Service-at-home type ─────────────────────────────────────────────────
  final selectedServiceType = 'visit'.obs; // Default to visit
  final addressController = TextEditingController();
  final notesController = TextEditingController();
  final RxBool isLocationLoading = false.obs;
  final RxDouble latitude = 23.8103.obs;
  final RxDouble longitude = 90.4125.obs;

  void updateServiceType(String type) => selectedServiceType.value = type;

  Future<void> fetchCurrentLocation() async {
    try {
      isLocationLoading.value = true;
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Utils.showErrorSnackBar(title: 'Error', message: 'Location services are disabled.');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Utils.showErrorSnackBar(title: 'Error', message: 'Location permissions are denied');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Utils.showErrorSnackBar(title: 'Error', message: 'Location permissions are permanently denied');
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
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
        Utils.showSuccessSnackBar(title: 'Success', message: 'Location detected: ${place.locality}');
      }
    } catch (e) {
      Utils.showErrorSnackBar(title: 'Error', message: 'Failed to get location: $e');
    } finally {
      isLocationLoading.value = false;
    }
  }

  // ── Booking submission ───────────────────────────────────────────────────
  Future<void> submitBooking() async {
    if (selectedServiceIds.isEmpty) {
      Utils.showErrorSnackBar(title: 'Error', message: 'Please select at least one service');
      return;
    }

    if (selectedDate.value == null) {
      Utils.showErrorSnackBar(title: 'Error', message: 'Please select a date');
      return;
    }

    if (selectedTime.value == null) {
      Utils.showErrorSnackBar(title: 'Error', message: 'Please select a time');
      return;
    }

    if (selectedServiceType.value == 'home' && addressController.text.isEmpty) {
      Utils.showErrorSnackBar(title: 'Error', message: 'Please enter your address for home service');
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

      double lat = latitude.value;
      double lng = longitude.value;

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
        Utils.showSuccessSnackBar(title: 'Success', message: 'Booking placed successfully');
        // Navigate or Clear form
        Get.offAllNamed(Routes.PARENT_SCREEN); // Or some success screen
      } else {
        log('❌ Booking failed: ${response.errorMessage}');
        Utils.showErrorSnackBar(title: 'Error', message: response.errorMessage);
      }
    } catch (e) {
      log('❌ Unexpected Error during booking: $e');
      Utils.showErrorSnackBar(title: 'Error', message: 'An unexpected error occurred');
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
    final newMonth = DateTime(
      currentMonth.value.year,
      currentMonth.value.month + monthOffset,
    );
    final today = DateTime.now();
    final earliestMonth = DateTime(today.year, today.month);
    
    if (newMonth.isBefore(earliestMonth)) {
      return;
    }
    currentMonth.value = newMonth;
  }

  String getFormattedDate() {
    if (selectedDate.value == null) return 'dd/mm/yy';
    return DateFormat('dd/MM/yy').format(selectedDate.value!);
  }

  String getFormattedTime() => selectedTime.value ?? 'time';

  // ── Review submission ───────────────────────────────────────────────────
  Future<void> postReview() async {
    final comment = reviewCommentController.text.trim();
    if (comment.isEmpty) {
      Utils.showErrorSnackBar(title: 'Error', message: 'Please write a comment');
      return;
    }

    final profileId = professional.value?.id;
    if (profileId == null) {
      Utils.showErrorSnackBar(title: 'Error', message: 'Professional profile not found');
      return;
    }

    try {
      isLoading.value = true;

      final body = {
        "professionalProfileId": profileId,
        "rating": selectedReviewRating.value.toInt(),
        "comment": comment,
      };

      log('📡 Posting review: $body');

      final response = await _networkCaller.postRequest(
        url: '${Urls.baseUrl}${Urls.review}',
        body: body,
      );

      if (response.isSuccess) {
        log('✅ Review posted successfully');
        Utils.showSuccessSnackBar(title: 'Success', message: 'Review posted successfully');
        reviewCommentController.clear();
        selectedReviewRating.value = 3.0; // Reset
        fetchProfessionalDetails();
        fetchReviews();
      } else {
        log('❌ Review failed: ${response.errorMessage}');
        Utils.showInfoSnackBar(
          title: 'This Service is not booked yet',
          message: 'You can leave a review after your booking service is completed',
        );
      }
    } catch (e) {
      log('❌ Unexpected Error during review: $e');
      Utils.showErrorSnackBar(title: 'Error', message: 'An unexpected error occurred');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    addressController.dispose();
    notesController.dispose();
    reviewCommentController.dispose();
    super.onClose();
  }
}
