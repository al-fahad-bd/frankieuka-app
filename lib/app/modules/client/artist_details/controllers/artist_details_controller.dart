import 'package:flutter/material.dart';
import 'package:frankieuka/app/data/models/home/professional_model.dart';
import 'package:frankieuka/app/data/models/service/service_model.dart';
import 'package:frankieuka/core/services/api_services/api_exception.dart';
import 'package:frankieuka/core/services/api_services/api_service.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ArtistDetailsController extends GetxController {
  //Implement ArtistDetailsController

  final ApiService _apiService = ApiService();

  /// Professional data
  final Rx<ProfessionalModel?> professional = Rx<ProfessionalModel?>(null);
  final RxList<ServiceModel> services = <ServiceModel>[].obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;
  
  /// Professional ID from arguments
  String? professionalId;

  @override
  void onInit() {
    super.onInit();
    
    // Get professional ID from arguments
    final args = Get.arguments as Map<String, dynamic>?;
    professionalId = args?['professionalId'];
    
    debugPrint('🎨 ArtistDetailsController initialized');
    debugPrint('👤 Professional ID: $professionalId');
    
    if (professionalId != null) {
      fetchProfessionalDetails();
    } else {
      errorMessage.value = 'Professional ID not provided';
      isLoading.value = false;
    }
  }

  /// Fetch professional details and services
  Future<void> fetchProfessionalDetails() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      debugPrint('📡 Fetching professional details for ID: $professionalId');

      final response = await _apiService.get<Map<String, dynamic>>(
        '/professionals/$professionalId',
      );

      debugPrint('✅ Professional Details API Response received');
      debugPrint('📊 Response success: ${response?['success']}');

      if (response != null && response['success'] == true) {
        final data = response['data'];
        
        // Parse professional data
        professional.value = ProfessionalModel.fromJson(data);
        debugPrint('✅ Professional: ${professional.value?.name}');
        
        // Parse services
        if (data['services'] != null && data['services'] is List) {
          final List<dynamic> servicesData = data['services'];
          services.value = servicesData
              .map((json) => ServiceModel.fromJson(json))
              .toList();
          
          debugPrint('✅ Loaded ${services.length} services');
          
          // Log first service for debugging
          if (services.isNotEmpty) {
            final first = services.first;
            debugPrint('📦 First service: ${first.title}');
            debugPrint('   - Duration: ${first.durationInMinutes} min');
            debugPrint('   - Price: \$${first.price}');
          }
        } else {
          services.value = [];
          debugPrint('⚠️ No services found');
        }
      } else {
        errorMessage.value = response?['message'] ?? 'Failed to load professional details';
        debugPrint('❌ API Error: ${errorMessage.value}');
      }
    } on ApiException catch (e) {
      errorMessage.value = e.message;
      debugPrint('❌ API Exception: ${e.message}');
    } catch (e, stackTrace) {
      errorMessage.value = 'An unexpected error occurred';
      debugPrint('❌ Unexpected Error: $e');
      debugPrint('Stack trace: $stackTrace');
    } finally {
      isLoading.value = false;
    }
  }

  /// Refresh professional details
  Future<void> refreshProfessionalDetails() async {
    await fetchProfessionalDetails();
  }

  /// artis details tab bar controller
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


  /// service controller
  final RxBool isServiceSelected = false.obs;


  /// service at home controller
  final selectedServiceType = ''.obs;

  void updateServiceType(String type) => selectedServiceType.value = type;

  /// date and time controller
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

  void selectDate(DateTime date) {
    selectedDate.value = date;
  }

  void selectTime(String time) {
    selectedTime.value = time;
  }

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

  String getFormattedTime() {
    return selectedTime.value ?? '11:00 pm';
  }

}
