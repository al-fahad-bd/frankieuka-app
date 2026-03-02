import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:frankieuka/app/modules/Professionals/homeScreen/views/widgets/appbare.dart';
import 'package:frankieuka/app/modules/Professionals/bookingInfo/controllers/booking_info_controller.dart';

class BookingInfoView extends GetView<BookingInfoController> {
  const BookingInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF000C2B)
          : const Color(0xFFFBFBFB),

      body: SafeArea(
        child: Column(
          children: [
            const HomeHeaderWidget(),
            Container(
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? Colors.transparent : Colors.white,
                border: Border.all(color: const Color(0xFFCCA76A)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Obx(
                () => Row(
                  children: [
                    _buildTab('Pending', 0, context),
                    _buildTab('Upcoming', 1, context),
                    _buildTab('Past', 2, context),
                  ],
                ),
              ),
            ),

            // Section Header (Only for Pending tab as per design)
            Obx(
              () => controller.selectedTab.value == 0
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Pending Requests',
                            style: TextStyle(
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF001A51),
                              fontSize: 16,
                              fontFamily: 'Urbanist',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: const Text(
                              'View all',
                              style: TextStyle(
                                color: Color(0xFFCCA76A),
                                fontSize: 14,
                                fontFamily: 'Urbanist',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
            ),

            const SizedBox(height: 14),

            /// ===============================
            /// Booking List
            /// ===============================
            Expanded(
              child: Obx(
                () => ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: _getBookingsByTab(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Get bookings based on selected tab
  List<Widget> _getBookingsByTab() {
    switch (controller.selectedTab.value) {
      case 0: // Pending
        return [
          _buildBookingCard(
            name: 'Jane Cooper',
            date: 'October 28, 2025',
            invoiceNumber: 'LV20251028110001',
            service: 'Men\'s Haircut & Styling',
            imagePath: 'assets/images/profile.png',
            status: 'Pending',
            statusColor: const Color(0xFFFFA575),
            showAcceptDecline: true,
            isPastTab: false,
          ),
          const SizedBox(height: 16),
          _buildBookingCard(
            name: 'Albert Flores',
            date: 'October 28, 2025',
            invoiceNumber: 'LV20251028110002',
            service: 'Men\'s Haircut & Styling',
            imagePath: 'assets/images/profile.png',
            status: 'Pending',
            statusColor: const Color(0xFFFFA575),
            showAcceptDecline: true,
            isPastTab: false,
          ),
        ];
      case 1: // Upcoming
        return [
          _buildBookingCard(
            name: 'Albert Flores',
            date: 'October 28, 2025',
            invoiceNumber: 'LV20251028110001',
            service: 'Men\'s Haircut & Styling',
            imagePath: 'assets/images/profile.png',
            status: 'Accepted',
            statusColor: const Color(0xFF00C9A7),
            showAcceptDecline: false,
            isPastTab: false,
          ),
          const SizedBox(height: 16),
          _buildBookingCard(
            name: 'Jane Cooper',
            date: 'October 29, 2025',
            invoiceNumber: 'LV20251029110001',
            service: 'Men\'s Haircut & Styling',
            imagePath: 'assets/images/profile.png',
            status: 'Accepted',
            statusColor: const Color(0xFF00C9A7),
            showAcceptDecline: false,
            isPastTab: false,
          ),
          const SizedBox(height: 16),
          _buildBookingCard(
            name: 'Robert Fox',
            date: 'October 30, 2025',
            invoiceNumber: 'LV20251030110001',
            service: 'Men\'s Haircut & Styling',
            imagePath: 'assets/images/profile.png',
            status: 'Accepted',
            statusColor: const Color(0xFF00C9A7),
            showAcceptDecline: false,
            isPastTab: false,
          ),
        ];
      case 2: // Past
        return [
          _buildBookingCard(
            name: 'Albert Flores',
            date: 'October 28, 2025',
            invoiceNumber: 'LV20251028110001',
            service: 'Men\'s Haircut & Styling',
            imagePath: 'assets/images/profile.png',
            status: 'Canceled',
            statusColor: const Color(0xFFFD6C57),
            showAcceptDecline: false,
            isPastTab: true,
          ),
          const SizedBox(height: 16),
          _buildBookingCard(
            name: 'Albert Flores',
            date: 'October 28, 2025',
            invoiceNumber: 'LV20251028110002',
            service: 'Men\'s Haircut & Styling',
            imagePath: 'assets/images/profile.png',
            status: 'Completed',
            statusColor: const Color(0xFF8E98FF),
            showAcceptDecline: false,
            isPastTab: true,
          ),
          const SizedBox(height: 16),
          _buildBookingCard(
            name: 'Jane Cooper',
            date: 'October 25, 2025',
            invoiceNumber: 'LV20251025110001',
            service: 'Men\'s Haircut & Styling',
            imagePath: 'assets/images/profile.png',
            status: 'Completed',
            statusColor: const Color(0xFF8E98FF),
            showAcceptDecline: false,
            isPastTab: true,
          ),
        ];
      default:
        return [];
    }
  }

  /// ===============================
  /// Tab Item
  /// ===============================
  Widget _buildTab(String title, int index, BuildContext context) {
    final isSelected = controller.selectedTab.value == index;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Expanded(
      child: GestureDetector(
        onTap: () => controller.changeTab(index),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFCCA76A) : Colors.transparent,
            borderRadius: index == 0
                ? const BorderRadius.only(
                    topLeft: Radius.circular(7),
                    bottomLeft: Radius.circular(7),
                  )
                : index == 2
                ? const BorderRadius.only(
                    topRight: Radius.circular(7),
                    bottomRight: Radius.circular(7),
                  )
                : null,
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : (isDark ? Colors.white : const Color(0xFF001A51)),
              fontSize: 16,
              fontFamily: 'Urbanist',
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  /// ===============================
  /// Booking Card
  /// ===============================
  Widget _buildBookingCard({
    required String name,
    required String date,
    required String invoiceNumber,
    required String service,
    required String imagePath,
    required String status,
    required Color statusColor,
    required bool showAcceptDecline,
    bool isPastTab = false,
  }) {
    final cardId = invoiceNumber;

    return Obx(() {
      final isExpanded = controller.isCardExpanded(cardId);

      return Builder(
        builder: (context) {
          final isDark = Theme.of(context).brightness == Brightness.dark;
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF0E1836) : Colors.white,
              border: Border.all(
                color: isDark
                    ? const Color(0xFF1F3265)
                    : const Color(0xFFE2E2E3),
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: isDark
                  ? []
                  : [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundImage: AssetImage(imagePath),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: isDark
                                        ? const Color(0xFFE2E2E3)
                                        : const Color(0xFF001A51),
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  date,
                                  style: TextStyle(
                                    color: isDark
                                        ? const Color(0xFFE2E2E3)
                                        : const Color(0xFF717182),
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(isDark ? 1 : 0.2),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Text(
                            status,
                            style: TextStyle(
                              color: isDark
                                  ? const Color(0xFF000C2B)
                                  : statusColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF1F3265)
                                : const Color(0xFFF5F7FF),
                            border: isDark
                                ? null
                                : Border.all(color: const Color(0xFFE2E2E3)),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.message_outlined,
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF001A51),
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                Divider(
                  color: isDark
                      ? const Color(0xFF1F3265)
                      : const Color(0xFFF0F2F5),
                ),
                const SizedBox(height: 16),

                _buildInfoRow('Invoice Number', invoiceNumber, context),
                const SizedBox(height: 12),
                _buildInfoRow('Service', service, context),

                // Expanded details
                if (isExpanded) ...[
                  const SizedBox(height: 12),
                  _buildInfoRow('Location', '102/B, Gulshan, Dhaka', context),
                  const SizedBox(height: 12),
                  _buildInfoRow(
                    'Appointment Date',
                    'October 29, 2025',
                    context,
                  ),
                  const SizedBox(height: 12),
                  _buildInfoRow('Appointment Time', '11:00 AM', context),
                  const SizedBox(height: 12),
                  _buildInfoRow(
                    'Payment Method',
                    'Debit Card (Stripe)',
                    context,
                  ),
                  const SizedBox(height: 12),
                  _buildInfoRow('Transaction ID', '45GRE1290342', context),
                  const SizedBox(height: 12),
                  _buildInfoRow('Notes', 'No allergies mentioned', context),

                  const SizedBox(height: 20),

                  // Service breakdown table
                  Container(
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF1F3265)
                          : const Color(0xFFF5F7FF),
                      borderRadius: BorderRadius.circular(12),
                      border: isDark
                          ? null
                          : Border.all(color: const Color(0xFFE2E2E3)),
                    ),
                    child: Column(
                      children: [
                        // Header
                        Container(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Text(
                                  'Service',
                                  style: TextStyle(
                                    color: isDark
                                        ? Colors.white
                                        : const Color(0xFF001A51),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  'Time',
                                  style: TextStyle(
                                    color: isDark
                                        ? Colors.white
                                        : const Color(0xFF001A51),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  'Price',
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                    color: isDark
                                        ? Colors.white
                                        : const Color(0xFF001A51),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Divider(
                          color: isDark
                              ? const Color(0xFF323446)
                              : const Color(0xFFE2E2E3),
                          height: 1,
                        ),
                        _buildServiceRow('Haircut', '45m', '\$40', context),
                        Divider(
                          color: isDark
                              ? const Color(0xFF323446)
                              : const Color(0xFFE2E2E3),
                          height: 1,
                        ),
                        _buildServiceRow('Beard Trim', '20m', '\$20', context),
                        Divider(
                          color: isDark
                              ? const Color(0xFF323446)
                              : const Color(0xFFE2E2E3),
                          height: 1,
                        ),
                        _buildServiceRow(
                          'Haircoloring',
                          '45m',
                          '\$85',
                          context,
                        ),
                        Divider(
                          color: isDark
                              ? const Color(0xFF323446)
                              : const Color(0xFFE2E2E3),
                          height: 1,
                        ),
                        // Total
                        Container(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Text(
                                  'Amount Paid',
                                  style: TextStyle(
                                    color: isDark
                                        ? Colors.white
                                        : const Color(0xFF001A51),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const Expanded(child: SizedBox()),
                              Expanded(
                                child: Text(
                                  '\$145',
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                    color: isDark
                                        ? Colors.white
                                        : const Color(0xFFCCA76A),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 20),

                /// Buttons - Different based on status
                if (isPastTab)
                  // Go back button for Past tab
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xFFCCA76A),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        'Go back',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFFCCA76A),
                          fontSize: 16,
                          fontFamily: 'Urbanist',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  )
                else if (showAcceptDecline)
                  // Accept & Decline Buttons (for Pending)
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Get.snackbar('Accept', 'Booking accepted');
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFCCA76A),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: const Text(
                              'Accept',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontFamily: 'Urbanist',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Get.snackbar('Decline', 'Booking declined');
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              border: Border.all(
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFFE2E2E3),
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              'Decline',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFF717182),
                                fontSize: 16,
                                fontFamily: 'Urbanist',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  // Completed & Decline Buttons (for Upcoming)
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Get.snackbar(
                              'Completed',
                              'Booking marked as completed',
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFCCA76A),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: const Text(
                              'Completed',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontFamily: 'Urbanist',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Get.snackbar('Decline', 'Booking declined');
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFFE2E2E3),
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              'Decline',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFF717182),
                                fontSize: 16,
                                fontFamily: 'Urbanist',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                const SizedBox(height: 20),

                /// View Details Button
                GestureDetector(
                  onTap: () {
                    controller.toggleCardExpansion(cardId);
                  },
                  child: Center(
                    child: Text(
                      isExpanded ? 'Hide Details' : 'View Details',
                      style: const TextStyle(
                        color: Color(0xFFCCA76A),
                        fontSize: 16,
                        fontFamily: 'Urbanist',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    });
  }

  /// Service row for the breakdown table
  Widget _buildServiceRow(
    String service,
    String time,
    String price,
    BuildContext context,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark
        ? const Color(0xFFE2E2E3)
        : const Color(0xFF717182);

    return Container(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              service,
              style: TextStyle(color: textColor, fontSize: 16),
            ),
          ),
          Expanded(
            child: Text(time, style: TextStyle(color: textColor, fontSize: 16)),
          ),
          Expanded(
            child: Text(
              price,
              textAlign: TextAlign.right,
              style: TextStyle(color: textColor, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  /// ===============================
  /// Info Row (FIXED)
  /// ===============================
  Widget _buildInfoRow(String label, String value, BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final labelColor = isDark ? Colors.white : const Color(0xFF001A51);
    final valueColor = isDark
        ? const Color(0xFFE2E2E3)
        : const Color(0xFF717182);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 150,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: labelColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Text(':', style: TextStyle(color: labelColor, fontSize: 16)),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(value, style: TextStyle(color: valueColor, fontSize: 16)),
        ),
      ],
    );
  }
}
