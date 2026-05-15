import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSearchBar extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Color? color;
  final Color? borderColor;

  const CustomSearchBar({
    super.key,
    this.controller,
    this.onChanged,
    this.onSubmitted, this.color, this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 48.h,
      decoration: BoxDecoration(
          color: color ??
              (isDark
                  ? const Color(0xFFE2E2E2).withAlpha(65)
                  : const Color(0xFFE8E8E8)),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
              color: borderColor ??
                  (isDark ? const Color(0xFFE2E2E3) : Colors.transparent))),
      child: Row(
        children: [
          SizedBox(width: 12.w),
          Icon(
            Icons.search,
            color: isDark ? Colors.white : const Color(0xFF717182),
            size: 20.r,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              onSubmitted: onSubmitted,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Urbanist',
                    color: isDark ? Colors.white : const Color(0xFF001A51),
                  ),
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Urbanist',
                      color: isDark
                          ? Colors.white.withOpacity(0.5)
                          : const Color(0xFF717182),
                    ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              cursorColor: isDark ? Colors.white : const Color(0xFFCCA76A),
            ),
          ),
          SizedBox(width: 12.w),
        ],
      ),
    );
  }
}