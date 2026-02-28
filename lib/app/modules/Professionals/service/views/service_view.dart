import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
      appBar: AppBar(
        leading: Utils.backButton(iconColor: AppColors.white),
        backgroundColor: AppColors.surfaceColor,
        title: Text(
          'ServiceView',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppColors.primaryColor,
            fontFamily: 'Black Sans',
            fontSize: 20.sp,
          ),
        ),

        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20.h),
                Obx(() => Utils.primaryButton(
                  context: context,
                  title: controller.isCreatingService.value 
                      ? 'Creating...' 
                      : '+ Add New Service',
                  onTap: controller.isCreatingService.value 
                      ? null 
                      : () {
                    showDialog(
                      context: context,
                      builder: (context) => AddServiceDialog(
                        onSave: (serviceData) async {
                          // Call the API
                          await controller.createService(
                            title: serviceData['title'],
                            description: serviceData['description'],
                            durationInMinutes: serviceData['durationInMinutes'],
                            serviceLocations: List<String>.from(serviceData['service_locations']),
                            category: serviceData['category'],
                            price: serviceData['price'],
                          );
                          
                          // Close dialog on success
                          if (!controller.isCreatingService.value) {
                            Navigator.pop(context);
                          }
                        },
                        onCancel: () {
                          Navigator.pop(context);
                        },
                      ),
                    );
                  },
                )),
                SizedBox(height: 10.h),
                ServiceCard(
                  title: 'Hair Styling & Blow Dry',
                  description: 'Professional Hair styling for any occasion',
                  price: '50',
                  duration: '60 mins',
                  availableAt: ['Studio', 'Client Location'],
                  isActive: controller.isActive1,
                  onEdit: () {},
                  onDelete: () {},
                  onToggle: (value) => controller.isActive1.value = value,
                ),

                ServiceCard(
                  title: 'Hair Styling & Blow Dry',
                  description: 'Professional Hair styling for any occasion',
                  price: '50',
                  duration: '60 mins',
                  availableAt: ['Studio', 'Client Location'],
                  isActive: controller.isActive2,
                  onEdit: () {},
                  onDelete: () {},
                  onToggle: (value) => controller.isActive2.value = value,
                ),

                ServiceCard(
                  title: 'Hair Styling & Blow Dry',
                  description: 'Professional Hair styling for any occasion',
                  price: '50',
                  duration: '60 mins',
                  availableAt: ['Studio', 'Client Location'],
                  isActive: controller.isActive3,
                  onEdit: () {},
                  onDelete: () {},
                  onToggle: (value) => controller.isActive3.value = value,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
