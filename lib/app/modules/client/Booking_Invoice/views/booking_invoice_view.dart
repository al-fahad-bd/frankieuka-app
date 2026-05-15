import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/modules/client/Booking_Invoice/views/widgets/cardwidgets.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:get/get.dart';
import '../controllers/booking_invoice_controller.dart';

class BookingInvoiceView extends GetView<BookingInvoiceController> {
  const BookingInvoiceView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundColor
          : AppColors.lightBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Tab Switcher
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Obx(
                () => Container(
                  decoration: BoxDecoration(
                    color: isDark ? Colors.transparent : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.primaryColor, width: 1),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => controller.switchTab(0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: controller.selectedTab.value == 0
                                  ? AppColors.primaryColor
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'Upcoming',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: controller.selectedTab.value == 0
                                    ? (isDark
                                          ? const Color(0xFF0A1628)
                                          : const Color(0xFF1F3265))
                                    : (isDark
                                          ? Colors.white
                                          : const Color(0xFF1F3265)),
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => controller.switchTab(1),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: controller.selectedTab.value == 1
                                  ? AppColors.primaryColor
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'History',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: controller.selectedTab.value == 1
                                    ? (isDark
                                          ? const Color(0xFF0A1628)
                                          : const Color(0xFF1F3265))
                                    : (isDark
                                          ? Colors.white
                                          : const Color(0xFF1F3265)),
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                return controller.selectedTab.value == 0
                    ? _buildUpcomingList()
                    : _buildHistoryList();
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUpcomingList() {
    return Obx(() {
      if (controller.upcomingBookings.isEmpty) {
        return RefreshIndicator(
          onRefresh: () => controller.getBookings(showLoader: false),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              SizedBox(height: 200.h),
              const Center(child: Text("No upcoming bookings")),
            ],
          ),
        );
      }
      return RefreshIndicator(
        onRefresh: () => controller.getBookings(showLoader: false),
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          itemCount: controller.upcomingBookings.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final booking = controller.upcomingBookings[index];
            return BookingCard(bookingData: booking);
          },
        ),
      );
    });
  }

  Widget _buildHistoryList() {
    return Obx(() {
      if (controller.historyBookings.isEmpty) {
        return RefreshIndicator(
          onRefresh: () => controller.getBookings(showLoader: false),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              SizedBox(height: 200.h),
              const Center(child: Text("No booking history")),
            ],
          ),
        );
      }
      return RefreshIndicator(
        onRefresh: () => controller.getBookings(showLoader: false),
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          itemCount: controller.historyBookings.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final booking = controller.historyBookings[index];
            return BookingCard(bookingData: booking);
          },
        ),
      );
    });
  }
}
