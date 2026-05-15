import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/Professionals/service/model/service_model.dart';
import 'package:frankieuka/app/shared_widgets/add_service_dialog.dart';
import 'package:frankieuka/app/shared_widgets/service_card.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/utils/utils.dart';

import 'package:get/get.dart';

import '../controllers/service_controller.dart';

class ServiceView extends GetView<ServiceController> {
  const ServiceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: Color(0xFFFFFFFF),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Utils.backButton(
          iconColor: const Color.fromARGB(255, 15, 13, 13),
        ),
        // backgroundColor: AppColors.surfaceColor,
        title: Text(
          'Services',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppColors.primaryColor,
            fontFamily: 'Black Sans',
            fontSize: 24.sp,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            SizedBox(height: 10.h),
            Obx(
              () => Utils.primaryButton(
                context: context,
                title: controller.isProcessing.value
                    ? 'Processing...'
                    : '+ Add New Service',
                onTap: controller.isProcessing.value
                    ? null
                    : () {
                        _showAddEditDialog(context);
                      },
              ),
            ),
            SizedBox(height: 20.h),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.servicesList.isEmpty) {
                  return Center(
                    child: Text(
                      'No services found. Add one!',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.appGrey,
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: controller.servicesList.length,
                  padding: EdgeInsets.only(bottom: 20.h),
                  itemBuilder: (context, index) {
                    final service = controller.servicesList[index];
                    // Map API strings to Display strings for UI
                    final List<String> displayLocations =
                        (service.serviceLocations ?? [])
                            .map(
                              (loc) => loc == 'MY_STUDIO'
                                  ? 'Studio'
                                  : 'Client Location',
                            )
                            .toList();

                    return ServiceCard(
                      title: service.title ?? '',
                      description: service.description ?? '',
                      price: service.price?.toString() ?? '0',
                      currency: service.currency,
                      duration: '${service.durationInMinutes ?? 0} mins',
                      availableAt: displayLocations,
                      isActive: service.isActive ?? false,
                      onEdit: () =>
                          _showAddEditDialog(context, service: service),
                      onDelete: () => _showDeleteConfirmation(context, service),
                      onToggle: (value) =>
                          controller.toggleServiceStatus(service.id!, value),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddEditDialog(BuildContext context, {ServiceData? service}) {
    showDialog(
      context: context,
      builder: (context) => AddServiceDialog(
        service: service,
        onSave: (serviceData) async {
          if (service != null) {
            // Update existing
            await controller.updateService(
              id: serviceData['id'],
              title: serviceData['title'],
              description: serviceData['description'],
              durationInMinutes: serviceData['durationInMinutes'],
              serviceLocations: List<String>.from(
                serviceData['service_locations'],
              ),
              category: serviceData['category'],
              price: serviceData['price'],
              currency: serviceData['currency'],
            );
          } else {
            // Create new
            await controller.createService(
              title: serviceData['title'],
              description: serviceData['description'],
              durationInMinutes: serviceData['durationInMinutes'],
              serviceLocations: List<String>.from(
                serviceData['service_locations'],
              ),
              category: serviceData['category'],
              price: serviceData['price'],
              currency: serviceData['currency'],
            );
          }

          // Close dialog on success
          if (!controller.isProcessing.value) {
            Navigator.pop(context);
          }
        },
        onCancel: () {
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, ServiceData service) {
    Get.dialog(
      AlertDialog(
        // backgroundColor: const Color(0xFF101B37),
        title: const Text(
          'Delete Service',
          style: TextStyle(color: Colors.black),
        ),
        content: Text(
          'Are you sure you want to delete "${service.title}"?',
          style: const TextStyle(color: Colors.black),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              controller.deleteService(service.id!);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
