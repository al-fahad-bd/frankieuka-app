import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class BookingCard extends StatefulWidget {
  final String title;
  final String date;
  final String invoiceNumber;
  final String status;
  final Color statusColor;
  final bool showCompleteButton;
  final String clientName;
  final String service;
  final String provider;
  final String location;
  final String appointmentDate;
  final String appointmentTime;
  final String paymentMethod;
  final String transactionId;
  final String notes;
  final List<ServiceItem> services;
  final String totalAmount;

  const BookingCard({
    super.key,
    required this.title,
    required this.date,
    required this.invoiceNumber,
    required this.status,
    required this.statusColor,
    required this.showCompleteButton,
    required this.clientName,
    required this.service,
    required this.provider,
    required this.location,
    required this.appointmentDate,
    required this.appointmentTime,
    required this.paymentMethod,
    required this.transactionId,
    required this.notes,
    required this.services,
    required this.totalAmount,
  });

  @override
  State<BookingCard> createState() => _BookingCardState();
}

class ServiceItem {
  final String name;
  final String time;
  final String price;

  ServiceItem({
    required this.name,
    required this.time,
    required this.price,
  });
}

class _BookingCardState extends State<BookingCard> with SingleTickerProviderStateMixin {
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

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: TextStyle(
                      color: isDark ? AppColors.primaryColor : const Color(0xFF1F3265),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.date,
                    style: TextStyle(
                      color: isDark ? Colors.white70 : const Color(0xFF717182),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),

              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: widget.statusColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      widget.status,
                      style: const TextStyle(
                        color: Color(0xFF0A1628),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  InkWell(
                    onTap: () {
                      Get.toNamed('/chat-with-prof');
                    },
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withOpacity(0.12) : const Color(0xFF1F3265),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Image.asset(
                        "assets/icons/chatIcon.png",
                        width: 20,
                        height: 20,
                        color: Colors.white,
                      ),
                    ),
                  ),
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
              Text(
                widget.invoiceNumber,
                style: TextStyle(
                  color: isDark ? Colors.white : const Color(0xFF717182),
                  fontSize: 14,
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
                _buildDetailRow('Client Name', widget.clientName, isDark),
                _buildDetailRow('Service', widget.service, isDark),
                _buildDetailRow('Provider', widget.provider, isDark),
                _buildDetailRow('Location', widget.location, isDark),
                _buildDetailRow('Appointment Date', widget.appointmentDate, isDark),
                _buildDetailRow('Appointment Time', widget.appointmentTime, isDark),
                _buildDetailRow('Payment Method', widget.paymentMethod, isDark),
                _buildDetailRow('Transaction ID', widget.transactionId, isDark),
                _buildDetailRow('Notes', widget.notes, isDark),
                
                const SizedBox(height: 16),
                
                // Service Details Table
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF0F1F35) : const Color(0xFFF8F6F9),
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
                                color: isDark ? Colors.white : const Color(0xFF1F3265),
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
                                color: isDark ? Colors.white : const Color(0xFF1F3265),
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
                                color: isDark ? Colors.white : const Color(0xFF1F3265),
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...widget.services.map((service) => _buildServiceRow(
                        service.name,
                        service.time,
                        service.price,
                        isDark,
                      )),
                      Divider(color: isDark ? const Color(0xFF2A3F5F) : Colors.grey.shade300, height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Amount Paid',
                            style: TextStyle(
                              color: isDark ? Colors.white : const Color(0xFF1F3265),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            widget.totalAmount,
                            style: TextStyle(
                              color: isDark ? Colors.white : const Color(0xFF1F3265),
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
          if (widget.showCompleteButton) ...[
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

  Widget _buildServiceRow(String service, String time, String price, bool isDark) {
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

