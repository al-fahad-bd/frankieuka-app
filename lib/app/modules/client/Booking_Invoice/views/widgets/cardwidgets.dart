import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:frankieuka/app/modules/client/Booking_Invoice/model/get_booking_model.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:intl/intl.dart';

class BookingCard extends StatefulWidget {
  final String? title;
  final String? date;
  final String? invoiceNumber;
  final String? status;
  final Color? statusColor;
  final bool? showCompleteButton;
  final String? clientName;
  final String? service;
  final String? provider;
  final String? location;
  final String? appointmentDate;
  final String? appointmentTime;
  final String? paymentMethod;
  final String? transactionId;
  final String? notes;
  final List<ServiceItem>? services;
  final String? totalAmount;
  final BookingData? bookingData;

  const BookingCard({
    super.key,
    this.title,
    this.date,
    this.invoiceNumber,
    this.status,
    this.statusColor,
    this.showCompleteButton,
    this.clientName,
    this.service,
    this.provider,
    this.location,
    this.appointmentDate,
    this.appointmentTime,
    this.paymentMethod,
    this.transactionId,
    this.notes,
    this.services,
    this.totalAmount,
    this.bookingData,
  });

  @override
  State<BookingCard> createState() => _BookingCardState();
}

class ServiceItem {
  final String name;
  final String time;
  final String price;

  ServiceItem({required this.name, required this.time, required this.price});
}

class _BookingCardState extends State<BookingCard>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpand() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  Color _getStatusColor(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return const Color(0xFFFFA575);
      case 'ACCEPTED':
        return const Color(0xFF00B2AE);
      case 'COMPLETED':
        return const Color(0xFF9B9FFF);
      case 'CANCELLED':
      case 'CANCEL':
        return const Color(0xFFFF6B6B);
      default:
        return const Color(0xFFFFA575);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final data = widget.bookingData;
    String displayTitle = widget.title ?? "Lavishly";
    String displayDate = widget.date ?? "";
    String displayStatus = widget.status ?? "Pending";
    Color displayStatusColor = widget.statusColor ?? const Color(0xFFFFA575);
    bool displayShowComplete = widget.showCompleteButton ?? false;

    if (data != null) {
      displayTitle = data.professionalProfile?.user?.name ?? "Artist";
      // Format scheduledAt
      if (data.scheduledAt != null) {
        final dt = DateTime.parse(data.scheduledAt!);
        displayDate = DateFormat('MMMM dd, yyyy').format(dt);
      }
      displayStatus = data.status ?? "Pending";
      displayStatusColor = _getStatusColor(displayStatus);
      displayShowComplete = displayStatus == 'Accepted';
    }

    Widget cardContent = Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.2) : Colors.grey.shade300,
          width: 1,
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ⭐ TOP SECTION
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayTitle,
                      style: TextStyle(
                        color: isDark
                            ? AppColors.primaryColor
                            : const Color(0xFF1F3265),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      displayDate,
                      style: TextStyle(
                        color: isDark ? Colors.white70 : const Color(0xFF717182),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: displayStatusColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      displayStatus,
                      style: const TextStyle(
                        color: Color(0xFF0A1628),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  // InkWell(
                  //   onTap: () {
                  //     Get.toNamed('/chat-with-prof');
                  //   },
                  //   borderRadius: BorderRadius.circular(30),
                  //   child: Container(
                  //     padding: const EdgeInsets.all(8),
                  //     decoration: BoxDecoration(
                  //       color: isDark
                  //           ? Colors.white.withOpacity(0.12)
                  //           : const Color(0xFF1F3265),
                  //       borderRadius: BorderRadius.circular(30),
                  //     ),
                  //     child: Image.asset(
                  //       "assets/icons/chatIcon.png",
                  //       width: 20,
                  //       height: 20,
                  //       color: Colors.white,
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Divider(color: Color(0xFFE5E5E5), height: 1),
          const SizedBox(height: 16),

          // ⭐ INVOICE NUMBER
          Row(
            children: [
              Text(
                'Invoice Number',
                style: TextStyle(
                  color: isDark ? Colors.white70 : const Color(0xFF1F3265),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                ':',
                style: TextStyle(
                  color: isDark ? Colors.white70 : const Color(0xFF1F3265),
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  data?.id ?? widget.invoiceNumber ?? "",
                  style: TextStyle(
                    color: isDark ? Colors.white : const Color(0xFF717182),
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          // ⭐ EXPANDED DETAILS
          SizeTransition(
            sizeFactor: _expandAnimation,
            axisAlignment: -1.0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                _buildDetailRow(
                  'Client Name',
                  data?.client?.name ?? widget.clientName ?? "",
                  isDark,
                ),
                _buildDetailRow(
                  'Service',
                  (data?.items?.isNotEmpty == true
                          ? data!.items!.first.title
                          : widget.service) ??
                      "",
                  isDark,
                ),
                _buildDetailRow(
                  'Artist',
                  data?.professionalProfile?.user?.name ??
                      widget.provider ??
                      "",
                  isDark,
                ),
                _buildDetailRow(
                  'Location',
                  data?.location?.address ?? widget.location ?? "",
                  isDark,
                ),
                _buildDetailRow(
                  'Appointment Date',
                  (data?.scheduledAt != null
                          ? DateFormat(
                              'MMMM dd, yyyy',
                            ).format(DateTime.parse(data!.scheduledAt!))
                          : widget.appointmentDate) ??
                      "",
                  isDark,
                ),
                _buildDetailRow(
                  'Appointment Time',
                  (data?.scheduledAt != null
                          ? DateFormat(
                              'hh:mm a',
                            ).format(DateTime.parse(data!.scheduledAt!))
                          : widget.appointmentTime) ??
                      "",
                  isDark,
                ),
                _buildDetailRow(
                  'Payment Status',
                  data?.paymentStatus ?? widget.paymentMethod ?? "",
                  isDark,
                ),
                _buildDetailRow(
                  'Booking ID',
                  data?.id ?? widget.transactionId ?? "",
                  isDark,
                ),
                _buildDetailRow(
                  'Notes',
                  data?.notes ?? widget.notes ?? "No notes",
                  isDark,
                ),

                const SizedBox(height: 16),

                // Service Details Table
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF0F1F35)
                        : const Color(0xFFF8F6F9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Service',
                              style: TextStyle(
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFF1F3265),
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              'Time',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFF1F3265),
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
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
                                    : const Color(0xFF1F3265),
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (data != null && data.items != null)
                        ...data.items!.map(
                          (item) => _buildServiceRow(
                            item.title ?? "",
                            '${item.durationInMinutes ?? 0}m',
                            '${item.price ?? 0} ${item.currency?.isNotEmpty == true ? item.currency : "USD"}',
                            isDark,
                          ),
                        )
                      else if (widget.services != null)
                        ...widget.services!.map(
                          (service) => _buildServiceRow(
                            service.name,
                            service.time,
                            service.price,
                            isDark,
                          ),
                        ),
                      Divider(
                        color: isDark
                            ? const Color(0xFF2A3F5F)
                            : Colors.grey.shade300,
                        height: 24,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Amount',
                            style: TextStyle(
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF1F3265),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            data != null
                                ? '${((data.totalAmountCents ?? 0) / 100).toStringAsFixed(0)} ${data.items?.isNotEmpty == true && data.items!.first.currency?.isNotEmpty == true ? data.items!.first.currency : ""}'
                                : (widget.totalAmount ?? ""),
                            style: TextStyle(
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF1F3265),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ⭐ COMPLETE BUTTON (IF TRUE)
          if (displayShowComplete) ...[
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text(
                  'Complete Booking',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],

          // ⭐ VIEW DETAILS BUTTON
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: _toggleExpand,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.primaryColor, width: 1),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _isExpanded ? 'Hide details' : 'View details',
                    style: const TextStyle(
                      color: Color(0xFFD4A574),
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedRotation(
                    turns: _isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: const Icon(
                      Icons.keyboard_arrow_down,
                      color: Color(0xFFD4A574),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    if (isDark) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 10),
          child: cardContent,
        ),
      );
    } else {
      return cardContent;
    }
  }

  Widget _buildDetailRow(String label, String value, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: TextStyle(
                color: isDark ? Colors.white70 : const Color(0xFF1F3265),
                fontSize: 13,
                fontWeight: isDark ? FontWeight.normal : FontWeight.w500,
              ),
            ),
          ),
          Text(
            ':',
            style: TextStyle(
              color: isDark ? Colors.white70 : const Color(0xFF1F3265),
              fontSize: 13,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: isDark ? Colors.white : const Color(0xFF717182),
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceRow(
    String service,
    String time,
    String price,
    bool isDark,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              service,
              style: TextStyle(
                color: isDark ? Colors.white : const Color(0xFF717182),
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              time,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isDark ? Colors.white : const Color(0xFF717182),
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              price,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: isDark ? Colors.white : const Color(0xFF717182),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
