import 'package:flutter/material.dart';
import 'package:frankieuka/app/modules/client/home/controllers/home_controller.dart';
import 'package:frankieuka/app/modules/client/home/model/client_service_model.dart';
import 'package:get/get.dart';

class SeeAllViewsController extends GetxController {
  final searchController = TextEditingController();
  final RxString searchQuery = ''.obs;

  // Grab the already-loaded list from HomeController
  HomeController get homeController => Get.find<HomeController>();

  List<Data> get allArtists => homeController.clientServices;

  List<Data> get filteredArtists {
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isEmpty) return allArtists;

    return allArtists.where((item) {
      final name = (item.user?.name ?? '').toLowerCase();
      final profession = (item.specialization ?? []).join(' ').toLowerCase();
      return name.contains(query) || profession.contains(query);
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    searchController.addListener(() {
      searchQuery.value = searchController.text;
    });
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
