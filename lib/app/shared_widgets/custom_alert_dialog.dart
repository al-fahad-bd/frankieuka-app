import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/core/constants/app_colors.dart';
import 'package:lavishly/core/utils/utils.dart';

class TextFieldConfig {
  final String hintText;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? initialValue;

  TextFieldConfig({
    required this.hintText,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.initialValue,
  });
}

class ReusableAlertDialog extends StatefulWidget {
  final String title;
  final List<TextFieldConfig> textFields;
  final Function(List<String>) onSave;
  final VoidCallback onCancel;
  final String saveButtonLabel;
  final String cancelButtonLabel;
  final double? width;

  const ReusableAlertDialog({
    super.key,
    required this.title,
    required this.textFields,
    required this.onSave,
    required this.onCancel,
    this.saveButtonLabel = 'Save',
    this.cancelButtonLabel = 'Cancel',
    this.width,
  });

  @override
  State<ReusableAlertDialog> createState() => _ReusableAlertDialogState();
}

class _ReusableAlertDialogState extends State<ReusableAlertDialog> {
  late List<TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _controllers = widget.textFields
        .map((field) => TextEditingController(text: field.initialValue ?? ''))
        .toList();
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      backgroundColor: isDark ? const Color(0xFF1E3A5F) : Colors.white,
      child: SizedBox(
        width: widget.width ?? 0.85.sw,
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title
                Text(
                  widget.title,
                  style: TextStyle(
                    color: isDark ? Colors.white : const Color(0xFF001A51),
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Urbanist',
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24.h),

                // Text Fields
                Column(
                  children: [
                    for (int i = 0; i < widget.textFields.length; i++)
                      Padding(
                        padding: EdgeInsets.only(bottom: 16.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextField(
                              controller: _controllers[i],
                              obscureText: widget.textFields[i].obscureText,
                              keyboardType: widget.textFields[i].keyboardType,
                              style: TextStyle(
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFF001A51),
                                fontSize: 14.sp,
                                fontFamily: 'Urbanist',
                                fontWeight: FontWeight.w500,
                              ),
                              decoration: InputDecoration(
                                hintText: widget.textFields[i].hintText,
                                hintStyle: TextStyle(
                                  color: isDark
                                      ? Colors.white38
                                      : const Color(0xFF717182),
                                  fontSize: 13.sp,
                                  fontFamily: 'Urbanist',
                                ),
                                filled: true,
                                fillColor: isDark
                                    ? Colors.white.withValues(alpha: 0.05)
                                    : const Color(0xFFF0F2F5),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 12.h,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                  borderSide: BorderSide.none,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                  borderSide: BorderSide(
                                    color: isDark
                                        ? Colors.white12
                                        : const Color(0xFFDCE2E9),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                  borderSide: const BorderSide(
                                    color: AppColors.primaryColor,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 24.h),

                // Buttons
                Row(
                  children: [
                    Expanded(
                      child: Utils.primaryButton(
                        context: context,
                        backgroundColor: isDark
                            ? Colors.white10
                            : const Color(0xFFF0F2F5),
                        title: widget.cancelButtonLabel,
                        textColor: isDark
                            ? Colors.white70
                            : const Color(0xFF717182),
                        radius: 12.r,
                        onTap: () {
                          widget.onCancel();
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Utils.primaryButton(
                        context: context,
                        backgroundColor: AppColors.primaryColor,
                        title: widget.saveButtonLabel,
                        textColor: Colors.white,
                        radius: 12.r,
                        onTap: () {
                          final values = _controllers
                              .map((c) => c.text)
                              .toList();
                          widget.onSave(values);
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
