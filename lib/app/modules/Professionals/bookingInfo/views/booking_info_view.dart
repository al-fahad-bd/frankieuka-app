import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lavishly/app/modules/Professionals/homeScreen/model/dashboard_model.dart';
import 'package:lavishly/app/modules/Professionals/homeScreen/views/widgets/appbare.dart';
import 'package:lavishly/app/modules/Professionals/bookingInfo/controllers/booking_info_controller.dart';
import 'package:lavishly/app/modules/Professionals/homeScreen/controllers/home_screen_controller.dart';
import 'package:lavishly/core/utils/utils.dart';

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
                          // Text(
                          //   'Pending Requests',
                          //   style: TextStyle(
                          //     color: isDark
                          //         ? Colors.white
                          //         : const Color(0xFF001A51),
                          //     fontSize: 16,
                          //     fontFamily: 'Urbanist',
                          //     fontWeight: FontWeight.w600,
                          //   ),
                          // ),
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
              child: Obx(() {
                if (controller.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFFCCA76A)),
                  );
                }

                final bookings = _getBookingsByTab();
                if (bookings.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 64,
                          color: isDark
                              ? const Color(0xFF1F3265)
                              : const Color(0xFFE2E2E3),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No bookings found',
                          style: TextStyle(
                            color: isDark
                                ? const Color(0xFFE2E2E3)
                                : const Color(0xFF717182),
                            fontSize: 16,
                            fontFamily: 'Urbanist',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: bookings.length,
                  itemBuilder: (context, index) {
                    return _buildBookingCard(
                      booking: bookings[index],
                      context: context,
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  /// Get bookings based on selected tab
  List<BookingItem> _getBookingsByTab() {
    switch (controller.selectedTab.value) {
      case 0:
        return controller.pendingBookings;
      case 1:
        return controller.upcomingBookings;
      case 2:
        return controller.pastBookings;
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
  /// Booking Card (Real Data)
  /// ===============================
  Widget _buildBookingCard({
    required BookingItem booking,
    required BuildContext context,
  }) {
    final cardId = booking.invoiceNumber ?? booking.id ?? '';
    final status = booking.status ?? '';
    final isPastTab = controller.selectedTab.value == 2;
    final showAcceptDecline = controller.selectedTab.value == 0; // Pending tab

    // Status color mapping
    Color statusColor;
    switch (status.toLowerCase()) {
      case 'pending':
        statusColor = const Color(0xFFFFA575);
        break;
      case 'accepted':
      case 'upcoming':
        statusColor = const Color(0xFF00C9A7);
        break;
      case 'completed':
        statusColor = const Color(0xFF8E98FF);
        break;
      case 'canceled':
      case 'cancelled':
        statusColor = const Color(0xFFFD6C57);
        break;
      default:
        statusColor = const Color(0xFFFFA575);
    }

    // Format date from scheduledAt
    final scheduledAt = booking.scheduledAt ?? '';
    String formattedDate = scheduledAt;
    String formattedTime = '';
    if (scheduledAt.isNotEmpty) {
      try {
        final dt = DateTime.parse(scheduledAt).toLocal();
        final months = [
          '',
          'January',
          'February',
          'March',
          'April',
          'May',
          'June',
          'July',
          'August',
          'September',
          'October',
          'November',
          'December',
        ];
        formattedDate = '${months[dt.month]} ${dt.day}, ${dt.year}';
        final hour = dt.hour > 12
            ? dt.hour - 12
            : (dt.hour == 0 ? 12 : dt.hour);
        final minute = dt.minute.toString().padLeft(2, '0');
        final period = dt.hour >= 12 ? 'PM' : 'AM';
        formattedTime = '$hour:$minute $period';
      } catch (_) {}
    }

    // Location
    final location = booking.location;
    final locationText = [
      location?.address,
      location?.city,
      location?.state,
      location?.country,
    ].where((e) => e != null && e.isNotEmpty).join(', ');

    // Services summary (first service title for header row)
    final services = booking.services ?? [];
    final serviceTitle = services.isNotEmpty
        ? services.map((s) => s.title ?? '').join(', ')
        : 'N/A';

    // Total amount
    final servicesSum = services.fold<num>(0, (sum, s) => sum + (s.price ?? 0));
    final num totalAmount = servicesSum > 0
        ? servicesSum
        : (booking.totalamountCents ?? 0);

    final displayAmountStr = (totalAmount % 1 == 0)
        ? totalAmount.toInt().toString()
        : totalAmount.toStringAsFixed(2);

    // Client info
    final clientName = booking.client?.name ?? 'Unknown';
    final clientImage = booking.client?.profileImage ?? '';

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
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          /// Client Image
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: isDark
                                ? const Color(0xFF1F3265)
                                : const Color(0xFFF5F7FF),
                            backgroundImage: clientImage.isNotEmpty
                                ? NetworkImage(clientImage) as ImageProvider
                                : const AssetImage('assets/images/profile.png'),
                            onBackgroundImageError: (_, __) {},
                            child: clientImage.isEmpty
                                ? Icon(
                                    Icons.person,
                                    color: isDark
                                        ? Colors.white
                                        : const Color(0xFF001A51),
                                  )
                                : null,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  clientName,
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
                                  formattedDate,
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
                            color: statusColor.withValues(
                              alpha: isDark ? 1 : 0.2,
                            ),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Text(
                            _capitalize(status),
                            style: TextStyle(
                              color: isDark
                                  ? const Color(0xFF000C2B)
                                  : statusColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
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

                _buildInfoRow(
                  'Invoice Number',
                  booking.invoiceNumber ?? 'N/A',
                  context,
                ),
                const SizedBox(height: 12),
                _buildInfoRow('Service', serviceTitle, context),

                // Expanded details
                if (isExpanded) ...[
                  const SizedBox(height: 12),
                  _buildInfoRow(
                    'Location',
                    locationText.isNotEmpty ? locationText : 'N/A',
                    context,
                  ),
                  const SizedBox(height: 12),
                  _buildInfoRow(
                    'Appointment Date',
                    formattedDate.isNotEmpty ? formattedDate : 'N/A',
                    context,
                  ),
                  if (formattedTime.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _buildInfoRow('Appointment Time', formattedTime, context),
                  ],
                  const SizedBox(height: 12),
                  _buildInfoRow(
                    'Payment',
                    _capitalize(booking.paymentStatus ?? 'N/A'),
                    context,
                  ),
                  if (booking.notes != null && booking.notes!.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _buildInfoRow('Notes', booking.notes!, context),
                  ],

                  const SizedBox(height: 20),

                  // Service breakdown table
                  if (services.isNotEmpty)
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
                          // Service rows from API
                          ...services.map((svc) {
                            final durationStr = svc.duration != null
                                ? '${svc.duration}m'
                                : 'N/A';
                            final priceStr = svc.price != null
                                ? Utils.formatPrice(svc.price, svc.currency)
                                : 'N/A';
                            return Column(
                              children: [
                                _buildServiceRow(
                                  svc.title ?? 'N/A',
                                  durationStr,
                                  priceStr,
                                  context,
                                ),
                                Divider(
                                  color: isDark
                                      ? const Color(0xFF323446)
                                      : const Color(0xFFE2E2E3),
                                  height: 1,
                                ),
                              ],
                            );
                          }),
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
                                    Utils.formatPrice(
                                      displayAmountStr,
                                      booking.services?.isNotEmpty == true
                                          ? booking.services!.first.currency
                                          : null,
                                    ),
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

                SizedBox(height: 10.h),

                /// Buttons - Different based on status
                if (isPastTab)
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 0),
                      decoration: BoxDecoration(
                        border: Border.all(
                          // color: const Color(0xFFCCA76A),
                          color: Colors.white,
                          width: 0,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        'Go back',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          // color: Color(0xFFCCA76A),
                          color: Colors.white,
                          fontSize: 0,
                          fontFamily: 'Urbanist',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  )
                else if (controller.selectedTab.value == 1) // Upcoming tab
                  Builder(
                    builder: (context) {
                      final bookingStatus = (booking.status ?? '')
                          .toUpperCase();
                      if (bookingStatus == 'ACCEPTED') {
                        return GestureDetector(
                          onTap: () {
                            if (booking.id != null) {
                              Get.find<HomeScreenController>().startBooking(
                                booking.id!,
                              );
                            }
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFCCA76A),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: const Text(
                              'Start Booking',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontFamily: 'Urbanist',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        );
                      } else {
                        // status == 'STARTED'
                        return StartedBookingButton(booking: booking);
                      }
                    },
                  )
                else if (showAcceptDecline)
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            if (booking.id != null) {
                              Get.find<HomeScreenController>().acceptBooking(
                                booking.id!,
                              );
                            }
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
                            if (booking.id != null) {
                              Get.find<HomeScreenController>().declineBooking(
                                booking.id!,
                              );
                            }
                          },
                          child: Builder(
                            builder: (ctx) {
                              final dark =
                                  Theme.of(ctx).brightness == Brightness.dark;
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  border: Border.all(
                                    color: dark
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
                                    color: dark
                                        ? Colors.white
                                        : const Color(0xFF717182),
                                    fontSize: 16,
                                    fontFamily: 'Urbanist',
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              );
                            },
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

  /// ===============================
  /// Service Row
  /// ===============================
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
  /// Info Row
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
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: labelColor,
                    fontSize: 14,
                    fontFamily: 'Urbanist',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(' :', style: TextStyle(color: labelColor, fontSize: 14)),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 14,
              fontFamily: 'Urbanist',
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  /// Capitalize first letter
  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }
}

class StartedBookingButton extends StatefulWidget {
  final BookingItem booking;
  const StartedBookingButton({super.key, required this.booking});

  @override
  State<StartedBookingButton> createState() => _StartedBookingButtonState();
}

class _StartedBookingButtonState extends State<StartedBookingButton> {
  Timer? _timer;
  Duration _remaining = Duration.zero;
  bool _isTimeEnded = true;
  DateTime? _resultTime;

  @override
  void initState() {
    super.initState();
    _calculateTime();
    if (!_isTimeEnded) {
      _startTimer();
    }
  }

  void _calculateTime() {
    int duration = 0;
    if (widget.booking.services != null && widget.booking.services!.isNotEmpty) {
      duration = widget.booking.services!.first.durationInMinutes ?? 0;
    }
    if (widget.booking.startedAt != null) {
      try {
        _resultTime = DateTime.parse(widget.booking.startedAt!)
            .toLocal()
            .add(Duration(minutes: duration));
      } catch (_) {}
    }

    if (_resultTime != null) {
      final now = DateTime.now();
      if (_resultTime!.isAfter(now)) {
        _remaining = _resultTime!.difference(now);
        _isTimeEnded = false;
      } else {
        _remaining = Duration.zero;
        _isTimeEnded = true;
      }
    } else {
      _isTimeEnded = true;
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      final now = DateTime.now();
      if (_resultTime == null || now.isAfter(_resultTime!)) {
        setState(() {
          _remaining = Duration.zero;
          _isTimeEnded = true;
        });
        _timer?.cancel();
      } else {
        setState(() {
          _remaining = _resultTime!.difference(now);
        });
      }
    });
  }

  @override
  void didUpdateWidget(covariant StartedBookingButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    _calculateTime();
    if (!_isTimeEnded) {
      _startTimer();
    } else {
      _timer?.cancel();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (_isTimeEnded) {
      return GestureDetector(
        onTap: () {
          if (widget.booking.id != null) {
            Get.find<HomeScreenController>().completeBooking(widget.booking.id!);
          }
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFCCA76A),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Text(
            'COMPLETE',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontFamily: 'Urbanist',
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      );
    } else {
      return Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFCCA76A).withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Text(
                'STARTED',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontFamily: 'Urbanist',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F3265) : const Color(0xFFF0F2F5),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFCCA76A),
                width: 1,
              ),
            ),
            child: Text(
              _formatDuration(_remaining),
              style: TextStyle(
                color: isDark ? Colors.white : const Color(0xFF001A51),
                fontSize: 15,
                fontFamily: 'Urbanist',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      );
    }
  }
}
