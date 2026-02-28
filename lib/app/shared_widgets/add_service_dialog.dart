import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/utils/utils.dart';
import 'package:get/get.dart';

class AddServiceDialog extends StatefulWidget {
  final Function(Map<String, dynamic>) onSave;
  final VoidCallback onCancel;

  const AddServiceDialog({
    super.key,
    required this.onSave,
    required this.onCancel,
  });

  @override
  State<AddServiceDialog> createState() => _AddServiceDialogState();
}

class _AddServiceDialogState extends State<AddServiceDialog> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _durationController = TextEditingController();
  
  List<String> selectedLocations = [];
  String? selectedCategory; // API value (e.g., "HAIRCUT")
  String? selectedCategoryLabel; // Display value (e.g., "Haircut")
  
  // Available locations matching API format
  final List<String> availableLocations = ['My Studio', 'Client Location'];
  
  // Available categories matching API enum values
  final List<Map<String, String>> categories = [
    {'value': 'HAIRCUT', 'label': 'Haircut'},
    {'value': 'NAIL', 'label': 'Nail'},
    {'value': 'MAKEUP', 'label': 'Makeup'},
    {'value': 'SKIN', 'label': 'Skin'},
    {'value': 'TATTOO', 'label': 'Tattoo'},
    {'value': 'HAIR_STYLE', 'label': 'Hair Style'},
    {'value': 'HAIR_TRANSPLANT', 'label': 'Hair Transplant'},
    {'value': 'MASSAGE_EXPERT', 'label': 'Massage Expert'},
    {'value': 'THERAPIST', 'label': 'Therapist'},
    {'value': 'EYE_LASH', 'label': 'Eye Lash'},
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  /// Convert UI location to API format
  String _convertLocationToApiFormat(String location) {
    if (location == 'My Studio') return 'MY_STUDIO';
    if (location == 'Client Location') return 'CLIENT_LOCATION';
    return location;
  }

  /// Validate form before submission
  bool _validateForm() {
    if (_titleController.text.trim().isEmpty) {
      Get.snackbar('Validation Error', 'Please enter a service title');
      return false;
    }
    if (_descriptionController.text.trim().isEmpty) {
      Get.snackbar('Validation Error', 'Please enter a description');
      return false;
    }
    if (_priceController.text.trim().isEmpty) {
      Get.snackbar('Validation Error', 'Please enter a price');
      return false;
    }
    if (_durationController.text.trim().isEmpty) {
      Get.snackbar('Validation Error', 'Please enter duration');
      return false;
    }
    if (selectedCategory == null) {
      Get.snackbar('Validation Error', 'Please select a category');
      return false;
    }
    if (selectedLocations.isEmpty) {
      Get.snackbar('Validation Error', 'Please select at least one location');
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Color.fromARGB(255, 18, 29, 59),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.r),
        side: BorderSide(
          color: AppColors.surfaceColor,
          width: 2,
        ),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Add New Service',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(color: AppColors.primaryColor),
              ),
            ),
            SizedBox(height: 16.h),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Utils.customTextField(
                      controller: _titleController,
                      title: 'Service Title',
                      hintText: 'e.g., Hair Styling & Blow Dry',
                      context: context,
                    ),
                    SizedBox(height: 12.h),
                    Utils.customTextField(
                      controller: _descriptionController,
                      title: 'Service Description',
                      hintText: 'Write here...',
                      context: context,
                      maxLine: 2,
                    ),
                    SizedBox(height: 12.h),
                    
                    // Category Dropdown
                    Utils.customDropdownContainer(
                      context: context,
                      title: 'Category',
                      value: selectedCategoryLabel,
                      items: categories.map((cat) => cat['label']!).toList(),
                      hintText: 'Select Category',
                      onChanged: (value) {
                        setState(() {
                          selectedCategoryLabel = value;
                          // Find the matching category value
                          final category = categories.firstWhere(
                            (cat) => cat['label'] == value,
                          );
                          selectedCategory = category['value'];
                        });
                      },
                    ),
                    SizedBox(height: 12.h),
                    
                    Row(
                      children: [
                        Expanded(
                          child: Utils.customTextField(
                            controller: _priceController,
                            title: 'Price (\$)',
                            hintText: '00.00',
                            context: context,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: Utils.customTextField(
                            controller: _durationController,
                            title: 'Duration (min)',
                            hintText: '00',
                            context: context,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Service Available At',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Column(
                      children: availableLocations.map((location) {
                        final isSelected = selectedLocations.contains(location);
                        return Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                if (isSelected) {
                                  selectedLocations.remove(location);
                                } else {
                                  selectedLocations.add(location);
                                }
                              });
                            },
                            child: Row(
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: AppColors.primaryColor,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(4.r),
                                    color: Colors.transparent
                                  ),
                                  child: isSelected
                                      ? Icon(
                                          Icons.check,
                                          size: 16.sp,
                                          color: AppColors.primaryColor,
                                        )
                                      : null,
                                ),
                                SizedBox(width: 12.w),
                                Text(
                                  location,
                                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Utils.primaryButton(
              title: 'Add Service',
              onTap: () {
                if (!_validateForm()) return;

                // Convert locations to API format
                final apiLocations = selectedLocations
                    .map((loc) => _convertLocationToApiFormat(loc))
                    .toList();

                // Parse numeric values
                final price = double.tryParse(_priceController.text.trim()) ?? 0.0;
                final duration = int.tryParse(_durationController.text.trim()) ?? 0;

                widget.onSave({
                  'title': _titleController.text.trim(),
                  'description': _descriptionController.text.trim(),
                  'price': price,
                  'durationInMinutes': duration,
                  'service_locations': apiLocations,
                  'category': selectedCategory,
                });
              },
              context: context,
            ),
          ],
        ),
      ),
    );
  }
}
