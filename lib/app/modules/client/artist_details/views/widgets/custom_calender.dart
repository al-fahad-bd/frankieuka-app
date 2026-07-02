// Date Picker Modal
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/utils/utils.dart';
import '../../controllers/artist_details_controller.dart';

class CustomCalender extends StatelessWidget {
  final ArtistDetailsController controller;

  const CustomCalender({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      height: MediaQuery.of(context).size.height * 0.82,
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceColor : Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.r),
          topRight: Radius.circular(24.r),
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 24.h),
          Text(
            'Select Date',
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              fontFamily: 'Urbanist',
              color: isDark ? AppColors.white : const Color(0xFF001A51),
            ),
          ),
          SizedBox(height: 24.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Obx(() => _buildCalendar(context: context)),
          ),
          const Spacer(),
          Padding(
            padding: EdgeInsets.all(20.r),
            child: Row(
              children: [
                Expanded(
                  child: Utils.primaryButton(
                    context: context,
                    title: 'Back',
                    backgroundColor: isDark
                        ? AppColors.backgroundColor
                        : const Color(0xFFF0F2F5),
                    textColor: isDark
                        ? Colors.white70
                        : const Color(0xFF717182),
                    onTap: () => Navigator.pop(context),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Utils.primaryButton(
                    context: context,
                    title: 'Save',
                    onTap: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }

  Widget _buildCalendar({required BuildContext context}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        border: Border.all(
          color: isDark
              ? AppColors.inputTextColor.withValues(alpha: 0.3)
              : const Color(0xFFDCE2E9),
          width: 1.1.w,
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          _buildCalendarHeader(context: context),
          SizedBox(height: 20.h),
          _buildWeekDays(context: context),
          SizedBox(height: 12.h),
          _buildDaysGrid(context: context),
        ],
      ),
    );
  }

  Widget _buildCalendarHeader({required BuildContext context}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headerColor = isDark ? AppColors.white : const Color(0xFF001A51);

    final today = DateTime.now();
    final isEarliestMonth = controller.currentMonth.value.year <= today.year &&
        controller.currentMonth.value.month <= today.month;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              DateFormat('MMMM yyyy').format(controller.currentMonth.value),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w700,
                fontFamily: 'Urbanist',
                color: headerColor,
              ),
            ),
            SizedBox(width: 4.w),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: headerColor,
              size: 20.r,
            ),
          ],
        ),
        Row(
          children: [
            if (!isEarliestMonth)
              _buildHeaderNavButton(
                icon: Icons.chevron_left,
                onTap: () => controller.changeMonth(-1),
                isDark: isDark,
              ),
            if (isEarliestMonth)
              SizedBox(width: 34.r), // Matches width/padding of the nav button
            SizedBox(width: 10.w),
            _buildHeaderNavButton(
              icon: Icons.chevron_right,
              onTap: () => controller.changeMonth(1),
              isDark: isDark,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeaderNavButton({
    required IconData icon,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        padding: EdgeInsets.all(6.r),
        decoration: BoxDecoration(
          border: Border.all(
            color: isDark
                ? AppColors.white.withValues(alpha: 0.5)
                : const Color(0xFFDCE2E9),
            width: 1.w,
          ),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(
          icon,
          color: isDark ? AppColors.white : const Color(0xFF001A51),
          size: 20.r,
        ),
      ),
    );
  }

  Widget _buildWeekDays({required BuildContext context}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const weekDays = ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: weekDays
          .map(
            (day) => Expanded(
              child: Center(
                child: Text(
                  day,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isDark
                        ? AppColors.subTitleColor
                        : const Color(0xFF717182),
                    fontFamily: 'Urbanist',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildDaysGrid({required BuildContext context}) {
    final firstDayOfMonth = DateTime(
      controller.currentMonth.value.year,
      controller.currentMonth.value.month,
      1,
    );
    final lastDayOfMonth = DateTime(
      controller.currentMonth.value.year,
      controller.currentMonth.value.month + 1,
      0,
    );
    final daysInMonth = lastDayOfMonth.day;
    final startWeekday = firstDayOfMonth.weekday % 7;

    final previousMonth = DateTime(
      controller.currentMonth.value.year,
      controller.currentMonth.value.month - 1,
    );
    final daysInPreviousMonth = DateTime(
      previousMonth.year,
      previousMonth.month + 1,
      0,
    ).day;

    List<Widget> dayWidgets = [];

    // Previous month days
    for (int i = startWeekday - 1; i >= 0; i--) {
      dayWidgets.add(
        _buildDayCell(context, daysInPreviousMonth - i, false, false),
      );
    }

    // Current month days
    for (int day = 1; day <= daysInMonth; day++) {
      final date = DateTime(
        controller.currentMonth.value.year,
        controller.currentMonth.value.month,
        day,
      );
      final isSelected =
          controller.selectedDate.value != null &&
          date.year == controller.selectedDate.value!.year &&
          date.month == controller.selectedDate.value!.month &&
          date.day == controller.selectedDate.value!.day;

      dayWidgets.add(_buildDayCell(context, day, true, isSelected));
    }

    // Next month days
    final remainingCells = 42 - dayWidgets.length;
    for (int day = 1; day <= remainingCells; day++) {
      dayWidgets.add(_buildDayCell(context, day, false, false));
    }

    return Column(
      children: List.generate(6, (weekIndex) {
        return Padding(
          padding: EdgeInsets.only(bottom: 4.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (dayIndex) {
              final index = weekIndex * 7 + dayIndex;
              if (index < dayWidgets.length) {
                return dayWidgets[index];
              }
              return const Expanded(child: SizedBox());
            }),
          ),
        );
      }),
    );
  }

  Widget _buildDayCell(
    BuildContext context,
    int day,
    bool isCurrentMonth,
    bool isSelected,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);

    final cellDate = DateTime(
      controller.currentMonth.value.year,
      controller.currentMonth.value.month,
      day,
    );

    final isPastDate = isCurrentMonth && cellDate.isBefore(todayDate);
    final isSelectable = isCurrentMonth && !isPastDate;

    return Expanded(
      child: InkWell(
        onTap: isSelectable
            ? () {
                controller.selectDate(cellDate);
              }
            : null,
        borderRadius: BorderRadius.circular(10.r),
        child: Container(
          height: 38.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Text(
            '$day',
            style: TextStyle(
              fontFamily: 'Urbanist',
              color: isSelected
                  ? Colors.white
                  : (isSelectable
                        ? (isDark ? Colors.white : const Color(0xFF001A51))
                        : (isDark ? Colors.white24 : const Color(0xFFC4C4C7))),
              fontSize: 16.sp,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
