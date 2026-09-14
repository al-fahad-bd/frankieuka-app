import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../constants/app_colors.dart';

class Utils {
  /// App bar back button

  static Widget backButton({VoidCallback? onTapAction, Color? iconColor}) {
    return GestureDetector(
      onTap: () {
        Get.back();
        onTapAction;
      },
      child: Icon(Icons.arrow_back, color: iconColor ?? AppColors.primaryColor),
    );
  }

  /// primary button
  static Widget primaryButton({
    required BuildContext context,
    VoidCallback? onTap,
    String? title,
    Widget? child,
    double? radius,
    Color? backgroundColor,
    Color? borderColor,
    Color? textColor,
    double? width,
    double? borderWidth,
    double? height,
    double? fontSize,
    LinearGradient? gradient,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        width: width ?? double.infinity,
        height: height ?? 50.h,
        // padding: EdgeInsets.symmetric(vertical: 15.h),
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.primaryColor,
          borderRadius: BorderRadius.circular(radius ?? 12.r),
          border: Border.all(
            color: borderColor ?? Colors.transparent,
            width: borderWidth ?? 1.w,
          ),
          gradient: gradient,
          boxShadow: [
            BoxShadow(
              color: (backgroundColor ?? AppColors.primaryColor).withValues(
                alpha: 0.2,
              ),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child:
            child ??
            Text(
              title ?? ' ',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: textColor ?? Colors.white,
                fontSize: fontSize ?? 16.sp,
                fontWeight: FontWeight.w700,
                fontFamily: 'Urbanist',
              ),
            ),
      ),
    );
  }

  /// custom Text Form Field with label
  static Widget customTextField({
    required BuildContext context,
    String? title,
    String? hintText,
    double? hintFontSize,
    TextEditingController? controller,
    Widget? suffixIcon,
    Widget? prefixIcon,
    bool? obscureText,
    int? maxLine,
    Color? textColor,
    Color? borderColor,
    Color? filledColor,
    double? radius,
    ValueChanged<String>? onChanged,
    bool? readOnly,
    FontWeight? titleWeight,
    String? Function(String?)? validator,
    List<TextInputFormatter>? inputFormatters,
    TextInputType? keyboardType,
    double? width,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final widget = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color:
                  textColor ??
                  (isDark ? AppColors.white : const Color(0xFF001A51)),
              fontWeight: titleWeight ?? FontWeight.w700,
              fontSize: 14.sp,
              fontFamily: "Urbanist",
            ),
          ),
          SizedBox(height: 8.h),
        ],
        TextFormField(
          controller: controller,
          readOnly: readOnly ?? false,
          obscureText: obscureText ?? false,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color:
                textColor ?? (isDark ? Colors.white : const Color(0xFF001A51)),
            fontFamily: 'Urbanist',
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: isDark
                  ? AppColors.inputTextColor
                  : const Color(0xFF717182),
              fontWeight: FontWeight.w400,
              fontFamily: 'Urbanist',
              fontSize: hintFontSize ?? 14.sp,
            ),
            fillColor:
                filledColor ??
                (isDark ? AppColors.surfaceColor : const Color(0xFFF0F2F5)),
            filled: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 14.h,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color:
                    borderColor ??
                    (isDark ? Colors.transparent : const Color(0xFFDCE2E9)),
              ),
              borderRadius: BorderRadius.circular(radius ?? 12.r),
            ),
            disabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color:
                    borderColor ??
                    (isDark ? Colors.transparent : const Color(0xFFDCE2E9)),
              ),
              borderRadius: BorderRadius.circular(radius ?? 12.r),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primaryColor, width: 1.5),
              borderRadius: BorderRadius.circular(radius ?? 12.r),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(radius ?? 12.r),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
              borderRadius: BorderRadius.circular(radius ?? 12.r),
            ),
            suffixIcon: suffixIcon,
            prefixIcon: prefixIcon,
          ),
          validator: validator,
          maxLines: maxLine ?? 1,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          onChanged: onChanged,
        ),
      ],
    );

    return width != null ? SizedBox(width: width, child: widget) : widget;
  }

  /// custom drop down container
  static Widget customDropdownContainer({
    double? width,
    double? popupWidth,
    double? height,
    required BuildContext context,
    String? title,
    required String? value,
    double? radius,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    String? hintText,
    Color? backgroundColor,
    Color? selectedColor,
    EdgeInsetsGeometry? contentPadding,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: isDark
                  ? AppColors.inputTextColor
                  : const Color(0xFF001A51),
              fontWeight: FontWeight.w700,
              fontFamily: 'Urbanist',
              fontSize: 14.sp,
            ),
          ),
          SizedBox(height: 8.h),
        ],
        Container(
          height: height ?? 50.h,
          width: width ?? double.infinity,
          decoration: BoxDecoration(
            color:
                backgroundColor ??
                (isDark ? AppColors.surfaceColor : const Color(0xFFF0F2F5)),
            borderRadius: BorderRadius.circular(radius ?? 12.r),
            border: isDark ? null : Border.all(color: const Color(0xFFDCE2E9)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              hint: Padding(
                padding:
                    contentPadding ?? EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  hintText ?? 'Select',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: isDark
                        ? AppColors.inputTextColor
                        : const Color(0xFF717182),
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Urbanist',
                    fontSize: 14.sp,
                  ),
                ),
              ),
              value: value,
              isExpanded: true,
              dropdownColor: isDark ? AppColors.surfaceColor : Colors.white,
              icon: Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 24.r,
                  color: isDark
                      ? AppColors.inputTextColor
                      : const Color(0xFF717182),
                ),
              ),
              borderRadius: BorderRadius.circular(12.r),
              selectedItemBuilder: (BuildContext context) {
                return items.map((String item) {
                  return Container(
                    alignment: Alignment.centerLeft,
                    padding:
                        contentPadding ??
                        EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      item,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: isDark ? Colors.white : const Color(0xFF001A51),
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Urbanist',
                        fontSize: 14.sp,
                      ),
                    ),
                  );
                }).toList();
              },
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: isDark ? Colors.white : const Color(0xFF001A51),
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Urbanist',
                      fontSize: 14.sp,
                    ),
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  /// circle with gradient border
  static Widget gradientCircularIcon({
    String? iconPath,
    VoidCallback? onTap,
    IconData? icon,
    List<Color>? gradientColors,
    Color? iconColor,
    BuildContext? themeContext,
  }) {
    final isDark = themeContext != null
        ? Theme.of(themeContext).brightness == Brightness.dark
        : true;

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ShaderMask(
            shaderCallback: (bounds) {
              return LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors:
                    gradientColors ??
                    (isDark
                        ? AppColors.gradientBorder
                        : AppColors.gradientBorderLight),
              ).createShader(bounds);
            },
            child: Container(
              width: 44.w,
              height: 44.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
                color: Colors.transparent,
              ),
            ),
          ),
          iconPath != null
              ? Image.asset(
                  iconPath,
                  color:
                      iconColor ??
                      (isDark ? AppColors.white : const Color(0xFF001A51)),
                  width: 20.w,
                  height: 20.h,
                )
              : Icon(
                  icon,
                  color:
                      iconColor ??
                      (isDark ? Colors.white : const Color(0xFF001A51)),
                  size: 20.r,
                ),
        ],
      ),
    );
  }

  /// Professional Custom Snackbar
  static void showSnackBar({
    required String title,
    required String message,
    bool isError = false,
    bool isSuccess = false,
    Duration duration = const Duration(seconds: 3),
    SnackPosition position = SnackPosition.TOP,
  }) {
    final bool isDark = Get.isDarkMode;

    final Color bgColor = isError
        ? (isDark ? const Color(0xFF2C1517) : const Color(0xFFFFF1F2))
        : isSuccess
            ? (isDark ? const Color(0xFF132A1C) : const Color(0xFFF0FDF4))
            : (isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC));

    final Color borderColor = isError
        ? const Color(0xFFFECDD3)
        : isSuccess
            ? const Color(0xFFBBF7D0)
            : const Color(0xFFE2E8F0);

    final Color titleColor = isError
        ? const Color(0xFFE11D48)
        : isSuccess
            ? const Color(0xFF16A34A)
            : AppColors.primaryColor;

    final Color messageColor = isError
        ? (isDark ? const Color(0xFFFECDD3) : const Color(0xFF9F1239))
        : isSuccess
            ? (isDark ? const Color(0xFFBBF7D0) : const Color(0xFF14532D))
            : (isDark ? Colors.white70 : const Color(0xFF334155));

    final IconData iconData = isError
        ? Icons.error_outline_rounded
        : isSuccess
            ? Icons.check_circle_outline_rounded
            : Icons.info_outline_rounded;

    Get.snackbar(
      '',
      '',
      snackPosition: position,
      duration: duration,
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      borderRadius: 12.r,
      backgroundColor: bgColor,
      borderColor: borderColor,
      borderWidth: 1.w,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      icon: Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: titleColor.withValues(alpha: 0.12),
          shape: BoxShape.circle,
        ),
        child: Icon(iconData, color: titleColor, size: 22.r),
      ),
      titleText: Text(
        title,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w700,
          fontFamily: 'Urbanist',
          color: titleColor,
        ),
      ),
      messageText: Text(
        message,
        style: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w500,
          fontFamily: 'Urbanist',
          color: messageColor,
        ),
      ),
      boxShadows: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 15,
          offset: const Offset(0, 5),
        ),
      ],
      dismissDirection: DismissDirection.horizontal,
      forwardAnimationCurve: Curves.easeOutCubic,
      reverseAnimationCurve: Curves.easeInCubic,
    );
  }

  static void showSuccessSnackBar({
    required String title,
    required String message,
    Duration duration = const Duration(seconds: 3),
    SnackPosition position = SnackPosition.TOP,
  }) {
    showSnackBar(
      title: title,
      message: message,
      isSuccess: true,
      duration: duration,
      position: position,
    );
  }

  static void showErrorSnackBar({
    required String title,
    required String message,
    Duration duration = const Duration(seconds: 3),
    SnackPosition position = SnackPosition.TOP,
  }) {
    showSnackBar(
      title: title,
      message: message,
      isError: true,
      duration: duration,
      position: position,
    );
  }

  static void showInfoSnackBar({
    required String title,
    required String message,
    Duration duration = const Duration(seconds: 3),
    SnackPosition position = SnackPosition.TOP,
  }) {
    showSnackBar(
      title: title,
      message: message,
      duration: duration,
      position: position,
    );
  }

  /// Convert currency code (GBP, USD, EUR) to symbol (£, $, €)
  static String getCurrencySymbol(String? code) {
    if (code == null || code.trim().isEmpty) return '£';
    final clean = code.trim().toUpperCase();
    switch (clean) {
      case 'GBP':
        return '£';
      case 'EUR':
        return '€';
      case 'USD':
        return '\$';
      case 'BDT':
        return '৳';
      case '£':
      case '\$':
      case '€':
      case '৳':
        return clean;
      default:
        return '£';
    }
  }

  /// Format price with currency symbol, e.g. £100
  static String formatPrice(dynamic price, [String? currency]) {
    final symbol = getCurrencySymbol(currency);
    if (price == null) return '${symbol}0';

    num? parsedNum;
    if (price is num) {
      parsedNum = price;
    } else if (price is String) {
      parsedNum = num.tryParse(price);
    }

    if (parsedNum != null) {
      final formatted = (parsedNum % 1 == 0)
          ? parsedNum.toInt().toString()
          : parsedNum.toStringAsFixed(2);
      return '$symbol$formatted';
    }

    return '$symbol$price';
  }
}
