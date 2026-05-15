import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/Professionals/service/model/service_model.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:frankieuka/core/utils/utils.dart';
import 'package:get/get.dart';

class AddServiceDialog extends StatefulWidget {
  final ServiceData? service; // Added for editing
  final Future<void> Function(Map<String, dynamic>) onSave;
  final VoidCallback onCancel;

  const AddServiceDialog({
    super.key,
    this.service,
    required this.onSave,
    required this.onCancel,
  });

  @override
  State<AddServiceDialog> createState() => _AddServiceDialogState();
}

class _AddServiceDialogState extends State<AddServiceDialog> {
  bool _isLoading = false;

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _durationController = TextEditingController();

  List<String> selectedLocations = [];
  String? selectedCategory; // API value (e.g., "HAIRCUT")
  String? selectedCategoryLabel; // Display value (e.g., "Haircut")
  String? selectedCurrency; // Null to show hintText

  final List<String> currencies = [
    'USD',
    'EUR',
    'GBP',
    'INR',
    'BDT',
    'PKR',
    'AED',
    'SAR',
    'SGD',
    'CNY',
    'HKD',
    'AUD',
    'NZD',
    'CAD',
    'CHF',
    'JPY',
    'KRW',
    'VND',
  ];

  // Available locations matching API format
  final List<String> availableLocations = ['My Studio', 'Client Location'];

  // Available categories matching API ServiceCategory enum
  final List<Map<String, String>> categories = [
    {'value': 'HAIRCUT', 'label': 'Haircut'},
    {'value': 'NAILS', 'label': 'Nails'},
    {'value': 'TATTOO', 'label': 'Tattoo'},
    {'value': 'MASSAGE', 'label': 'Massage'},
    {'value': 'SKINCARE', 'label': 'Skincare'},
    {'value': 'EYELASH', 'label': 'Eyelash'},
    {'value': 'HAIRTRANSPLANT', 'label': 'Hair Transplant'},
    {'value': 'OTHER', 'label': 'Other'},
  ];

  @override
  void initState() {
    super.initState();
    // Initialize if editing
    if (widget.service != null) {
      _titleController.text = widget.service!.title ?? '';
      _descriptionController.text = widget.service!.description ?? '';
      _priceController.text = widget.service!.price?.toString() ?? '';
      _durationController.text =
          widget.service!.durationInMinutes?.toString() ?? '';

      selectedCategory = widget.service!.category;
      if (selectedCategory != null) {
        final cat = categories.firstWhereOrNull(
          (c) => c['value'] == selectedCategory,
        );
        selectedCategoryLabel = cat?['label'];
      }

      final locations = widget.service!.serviceLocations ?? [];
      for (var loc in locations) {
        if (loc == 'MY_STUDIO') {
          selectedLocations.add('My Studio');
        } else if (loc == 'CLIENT_LOCATION')
          selectedLocations.add('Client Location');
        else
          selectedLocations.add(loc);
      }
    }
  }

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
      Get.snackbar(
        'Validation Error',
        'Please enter a service title',
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }
    if (_descriptionController.text.trim().isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please enter a description',
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }
    if (_priceController.text.trim().isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please enter a price',
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }
    if (_durationController.text.trim().isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please enter duration',
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }
    if (selectedCategory == null) {
      Get.snackbar(
        'Validation Error',
        'Please select a category',
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }
    if (selectedLocations.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please select at least one location',
        snackPosition: SnackPosition.TOP,
      );
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.service != null;
    return Dialog(
      backgroundColor: Color(0xFFFFFFFF),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.r),
        side: const BorderSide(color: AppColors.surfaceColor, width: 2),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    isEditing ? 'Edit Service' : 'Add New Service',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Positioned(
                    right: 0,
                    child: GestureDetector(
                      onTap: widget.onCancel,
                      child: Icon(
                        Icons.close,
                        color: AppColors.primaryColor,
                        size: 24.sp,
                      ),
                    ),
                  ),
                ],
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Utils.customTextField(
                            controller: _priceController,
                            title: 'Price',
                            hintText: '00.00',
                            context: context,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Utils.customDropdownContainer(
                          context: context,
                          width: 75.w,
                          title: 'Currency',
                          value: selectedCurrency,
                          items: currencies,
                          hintText: 'USD',
                          contentPadding: EdgeInsets.symmetric(horizontal: 4.w),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                selectedCurrency = value;
                              });
                            }
                          },
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          flex: 2,
                          child: Utils.customTextField(
                            controller: _durationController,
                            title: 'Time (min)',
                            hintText: '00',
                            context: context,
                            keyboardType: TextInputType.number,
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
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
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
                                    color: Colors.transparent,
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
                                  style: Theme.of(context).textTheme.titleSmall
                                      ?.copyWith(
                                        color: AppColors.primaryColor,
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
              title: _isLoading
                  ? 'Processing...'
                  : (isEditing ? 'Save Changes' : 'Add Service'),
              onTap: _isLoading
                  ? null
                  : () async {
                      if (!_validateForm()) return;

                      // Convert locations to API format
                      final apiLocations = selectedLocations
                          .map((loc) => _convertLocationToApiFormat(loc))
                          .toList();

                      // Parse numeric values
                      final price =
                          double.tryParse(_priceController.text.trim()) ?? 0.0;
                      final duration =
                          int.tryParse(_durationController.text.trim()) ?? 0;

                      setState(() {
                        _isLoading = true;
                      });

                      await widget.onSave({
                        if (isEditing) 'id': widget.service!.id,
                        'title': _titleController.text.trim(),
                        'description': _descriptionController.text.trim(),
                        'price': price,
                        'currency': selectedCurrency ?? 'USD',
                        'durationInMinutes': duration,
                        'service_locations': apiLocations,
                        'category': selectedCategory,
                      });

                      if (mounted) {
                        setState(() {
                          _isLoading = false;
                        });
                      }
                    },
              context: context,
            ),
          ],
        ),
      ),
    );
  }
}
