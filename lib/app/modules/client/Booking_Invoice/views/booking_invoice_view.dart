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
      backgroundColor:
          isDark ? AppColors.backgroundColor : AppColors.lightBackgroundColor,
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
                    border: Border.all(
                      color: AppColors.primaryColor,
                      width: 1,
                    ),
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

            // Content
            Expanded(
              child: Obx(() => controller.selectedTab.value == 0
                  ? _buildUpcomingList()
                  : _buildHistoryList()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUpcomingList() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        BookingCard(
          title: 'Lavishly',
          date: 'October 28, 2025',
          invoiceNumber: 'LV2025102811O001',
          status: 'Pending',
          statusColor: const Color(0xFFFFA575),
          showCompleteButton: false,
          clientName: 'Adnan Rahman',
          service: 'Men\'s Haircut & Styling',
          provider: 'Leslie Alexander',
          location: '102/B, Gulshan, Dhaka',
          appointmentDate: 'October 29, 2025',
          appointmentTime: '11:00 AM',
          paymentMethod: 'Debit Card (Stripe)',
          transactionId: '45GRE1290342',
          notes: 'No allergies mentioned.',
          services: [
            ServiceItem(name: 'Haircut', time: '45m', price: '\$40'),
            ServiceItem(name: 'Beard Trim', time: '20m', price: '\$20'),
            ServiceItem(name: 'Haircoloring', time: '45m', price: '\$85'),
          ],
          totalAmount: '\$145',
        ),
        const SizedBox(height: 16),
        BookingCard(
          title: 'Lavishly',
          date: 'October 28, 2025',
          invoiceNumber: 'LV2025102811O001',
          status: 'Accepted',
          statusColor: const Color(0xFF00B2AE),
          showCompleteButton: true,
          clientName: 'Adnan Rahman',
          service: 'Men\'s Haircut & Styling',
          provider: 'Leslie Alexander',
          location: '102/B, Gulshan, Dhaka',
          appointmentDate: 'October 29, 2025',
          appointmentTime: '11:00 AM',
          paymentMethod: 'Debit Card (Stripe)',
          transactionId: '45GRE1290342',
          notes: 'No allergies mentioned.',
          services: [
            ServiceItem(name: 'Haircut', time: '45m', price: '\$40'),
            ServiceItem(name: 'Beard Trim', time: '20m', price: '\$20'),
            ServiceItem(name: 'Haircoloring', time: '45m', price: '\$85'),
          ],
          totalAmount: '\$145',
        ),
      ],
    );
  }

  Widget _buildHistoryList() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        BookingCard(
          title: 'Lavishly',
          date: 'October 28, 2025',
          invoiceNumber: 'LV2025102811O001',
          status: 'Completed',
          statusColor: const Color(0xFF9B9FFF),
          showCompleteButton: false,
          clientName: 'Adnan Rahman',
          service: 'Men\'s Haircut & Styling',
          provider: 'Leslie Alexander',
          location: '102/B, Gulshan, Dhaka',
          appointmentDate: 'October 29, 2025',
          appointmentTime: '11:00 AM',
          paymentMethod: 'Debit Card (Stripe)',
          transactionId: '45GRE1290342',
          notes: 'No allergies mentioned.',
          services: [
            ServiceItem(name: 'Haircut', time: '45m', price: '\$40'),
            ServiceItem(name: 'Beard Trim', time: '20m', price: '\$20'),
            ServiceItem(name: 'Haircoloring', time: '45m', price: '\$85'),
          ],
          totalAmount: '\$145',
        ),
        const SizedBox(height: 16),
        BookingCard(
          title: 'Lavishly',
          date: 'October 28, 2025',
          invoiceNumber: 'LV2025102811O001',
          status: 'Cancel',
          statusColor: const Color(0xFFFF6B6B),
          showCompleteButton: false,
          clientName: 'Adnan Rahman',
          service: 'Men\'s Haircut & Styling',
          provider: 'Leslie Alexander',
          location: '102/B, Gulshan, Dhaka',
          appointmentDate: 'October 29, 2025',
          appointmentTime: '11:00 AM',
          paymentMethod: 'Debit Card (Stripe)',
          transactionId: '45GRE1290342',
          notes: 'No allergies mentioned.',
          services: [
            ServiceItem(name: 'Haircut', time: '45m', price: '\$40'),
            ServiceItem(name: 'Beard Trim', time: '20m', price: '\$20'),
            ServiceItem(name: 'Haircoloring', time: '45m', price: '\$85'),
          ],
          totalAmount: '\$145',
        ),
      ],
    );
  }
}