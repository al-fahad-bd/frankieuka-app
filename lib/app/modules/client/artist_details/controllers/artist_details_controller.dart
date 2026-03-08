import 'dart:developer';

import 'package:frankieuka/app/modules/client/home/model/client_service_model.dart';
import 'package:frankieuka/core/services/api_services/network_caller.dart';
import 'package:frankieuka/core/urls/urls.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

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
  final RxBool isServiceSelected = false.obs;

  // ── Service-at-home type ─────────────────────────────────────────────────
  final selectedServiceType = ''.obs;

  void updateServiceType(String type) => selectedServiceType.value = type;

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
