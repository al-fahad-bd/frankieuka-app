import 'package:flutter/material.dart';
import 'package:frankieuka/app/modules/Professionals/homeScreen/views/widgets/appbare.dart';
import 'package:get/get.dart';

import '../../../parent_screen/controllers/parent_screen_controller.dart';
import '../../bookingInfo/views/booking_info_view.dart';

class HomeScreenController extends GetxController {}

class HomeScreenView extends GetView<HomeScreenController> {
  const HomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF000C2B) : const Color(0xFFFBFBFB),
      body: SafeArea(
        child: Column(
          children: [
            const HomeHeaderWidget(),

            // Header Section
            // Container(
            //   width: double.infinity,
            //   padding: const EdgeInsets.only(bottom: 20),
            //   decoration: const BoxDecoration(color: Color(0xFF1F3265)),
            //   child: Padding(
            //     padding: const EdgeInsets.symmetric(horizontal: 20),
            //     child: Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: [
            //         const SizedBox(height: 10),
            //         // Top Bar with Profile, Logo, and Notification
            //         Row(
            //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //           children: [
            //             Container(
            //               width: 44,
            //               height: 44,
            //               decoration: BoxDecoration(
            //                 border: Border.all(
            //                   color: const Color(0xFF323446),
            //                   width: 1,
            //                 ),
            //                 borderRadius: BorderRadius.circular(31),
            //               ),
            //               child: ClipRRect(
            //                 borderRadius: BorderRadius.circular(31),
            //                 child: Image.asset(
            //                   'assets/icons/profilepro.png',
            //                   fit: BoxFit.cover,
            //                 ),
            //               ),
            //             ),
            //             const Text(
            //               'Lavishly',
            //               style: TextStyle(
            //                 color: Color(0xFFCCA76A),
            //                 fontSize: 40,
            //                 fontFamily: 'Black sans',
            //                 fontWeight: FontWeight.bold,
            //                 letterSpacing: -0.50,
            //               ),
            //             ),
            //             Container(
            //               padding: const EdgeInsets.all(10),
            //               decoration: BoxDecoration(
            //                 color: const Color(0x33323446),
            //                 border: Border.all(
            //                   color: const Color(0xFF323446),
            //                   width: 1,
            //                 ),
            //                 borderRadius: BorderRadius.circular(31),
            //               ),
            //               child: Image.asset(
            //                 'assets/icons/notificationpro.png',
            //                 width: 24,
            //                 height: 24,
            //                 color: Colors.white,
            //               ),
            //             ),
            //           ],
            //         ),
            //         const SizedBox(height: 16),
            //         // Welcome Text
            //         const Text(
            //           'Welcome back',
            //           style: TextStyle(
            //             color: Color(0xFFE2E2E3),
            //             fontSize: 16,
            //             fontFamily: 'Urbanist',
            //             fontWeight: FontWeight.w600,
            //             letterSpacing: -0.50,
            //           ),
            //         ),
            //         const SizedBox(height: 4),
            //         const Text(
            //           'Jessica Martinez',
            //           style: TextStyle(
            //             color: Colors.white,
            //             fontSize: 32,
            //             fontFamily: 'Urbanist',
            //             fontWeight: FontWeight.w600,
            //             height: 1.20,
            //           ),
            //         ),
            //         const SizedBox(height: 4),
            //         // Available Status
            //         Row(
            //           children: [
            //             Container(
            //               width: 10,
            //               height: 10,
            //               decoration: const BoxDecoration(
            //                 color: Color(0xFF00C950),
            //                 shape: BoxShape.circle,
            //               ),
            //             ),
            //             const SizedBox(width: 4),
            //             const Text(
            //               'Available for bookings',
            //               style: TextStyle(
            //                 color: Color(0xFF00C950),
            //                 fontSize: 12,
            //                 fontFamily: 'Urbanist',
            //                 fontWeight: FontWeight.w400,
            //                 letterSpacing: -0.50,
            //               ),
            //             ),
            //           ],
            //         ),
            //       ],
            //     ),
            //   ),
            // ),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Stats Cards Row 1
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.access_time,
                            iconBgColor: const Color(0x19FFFFFF),
                            value: '5',
                            valueColor: const Color(0xFFFD6C57),
                            label: 'Pending Request',
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.calendar_today,
                            iconBgColor: const Color(0x198E97FF),
                            value: '3',
                            valueColor: const Color(0xFF8E98FF),
                            label: 'Today\'s Booking',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Stats Cards Row 2
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.attach_money,
                            iconBgColor: const Color(0x1900C950),
                            value: '\$1,240',
                            valueColor: const Color(0xFF00C950),
                            label: 'This week Earning',
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.star,
                            iconBgColor: const Color(0x19CCA76A),
                            value: '4.8',
                            valueColor: const Color(0xFFCCA76A),
                            label: 'Rating',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Quick Action Section
                    Text(
                      'Quick Action',
                      style: TextStyle(
                        color: isDark ? Colors.white : const Color(0xFF001A51),
                        fontSize: 16,
                        fontFamily: 'Urbanist',
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.50,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Quick Action Cards
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isDark ? const Color(0xFF1F3265) : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: isDark ? [] : [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            child: Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: isDark ? const Color(0xFF000C2B) : const Color(0xFFF5F7FF),
                                    borderRadius: BorderRadius.circular(35),
                                  ),
                                  child: Image.asset(
                                    'assets/icons/mans.png',
                                    width: 32,
                                    height: 32,
                                    color: isDark ? Colors.white : const Color(0xFF001A51),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '5 New',
                                  style: TextStyle(
                                    color: isDark ? const Color(0xFF8E98FF) : const Color(0xFF717182),
                                    fontSize: 16,
                                    fontFamily: 'Urbanist',
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: -0.50,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                GestureDetector(
                                  onTap: () {
                                    Get.find<ParentScreenController>().changeIndex(1);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: isDark ? Colors.white : const Color(0xFFCCA76A),
                                        width: 1,
                                      ),
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Text(
                                      'View request',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: isDark ? Colors.white : const Color(0xFFCCA76A),
                                        fontSize: 14,
                                        fontFamily: 'Urbanist',
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: -0.50,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isDark ? const Color(0xFF1F3265) : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: isDark ? [] : [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: isDark ? const Color(0xFF000C2B) : const Color(0xFFF5F7FF),
                                    borderRadius: BorderRadius.circular(35),
                                  ),
                                  child: Image.asset(
                                    'assets/icons/servicepro.png',
                                    width: 32,
                                    height: 32,
                                    color: isDark ? Colors.white : const Color(0xFF001A51),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '5 New',
                                  style: TextStyle(
                                    color: isDark ? const Color(0xFF8E98FF) : const Color(0xFF717182),
                                    fontSize: 16,
                                    fontFamily: 'Urbanist',
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: -0.50,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                GestureDetector(
                                  onTap: () {
                                    Get.find<ParentScreenController>().changeIndex(1);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: isDark ? Colors.white : const Color(0xFFCCA76A),
                                        width: 1,
                                      ),
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Text(
                                      'Manage Services',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: isDark ? Colors.white : const Color(0xFFCCA76A),
                                        fontSize: 14,
                                        fontFamily: 'Urbanist',
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: -0.50,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Pending Requests Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Pending Requests',
                          style: TextStyle(
                            color: isDark ? Colors.white : const Color(0xFF001A51),
                            fontSize: 16,
                            fontFamily: 'Urbanist',
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.50,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.find<ParentScreenController>().changeIndex(1);
                          },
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
                    const SizedBox(height: 14),

                    // Pending Booking Cards
                    _buildPendingBookingCard(
                      name: 'Jane Cooper',
                      date: 'October 28, 2025',
                      invoiceNumber: 'LV20251028110001',
                      service: 'Men\'s Haircut & Styling',
                      imagePath: 'assets/images/profile.png',
                    ),
                    const SizedBox(height: 16),
                    _buildPendingBookingCard(
                      name: 'Jane Cooper',
                      date: 'October 28, 2025',
                      invoiceNumber: 'LV20251028110001',
                      service: 'Men\'s Haircut & Styling',
                      imagePath: 'assets/images/profile.png',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color iconBgColor,
    required String value,
    required Color valueColor,
    required String label,
  }) {
    return Builder(
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1F3265) : Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isDark ? [] : [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isDark ? iconBgColor : valueColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Icon(
                      icon,
                      color: isDark ? Colors.white : valueColor,
                      size: 24,
                    ),
                  ),
                  Text(
                    value,
                    style: TextStyle(
                      color: valueColor,
                      fontSize: 24,
                      fontFamily: 'Urbanist',
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.50,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              Text(
                label,
                style: TextStyle(
                  color: isDark ? const Color(0xFFE2E2E3) : const Color(0xFF717182),
                  fontSize: 16,
                  fontFamily: 'Urbanist',
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.50,
                ),
              ),
            ],
          ),
        );
      }
    );
  }

  Widget _buildPendingBookingCard({
    required String name,
    required String date,
    required String invoiceNumber,
    required String service,
    required String imagePath,
  }) {
    return Builder(
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0E1836) : Colors.white,
            border: Border.all(color: isDark ? const Color(0xFF1F3265) : const Color(0xFFE2E2E3)),
            borderRadius: BorderRadius.circular(16),
            boxShadow: isDark ? [] : [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundImage: AssetImage(imagePath),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: TextStyle(
                              color: isDark ? const Color(0xFFE2E2E3) : const Color(0xFF001A51),
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            date,
                            style: TextStyle(
                              color: isDark ? const Color(0xFFE2E2E3) : const Color(0xFF717182),
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFA575).withOpacity(isDark ? 1 : 0.2),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Text(
                          'Pending',
                          style: TextStyle(
                            color: isDark ? const Color(0xFF000C2B) : const Color(0xFFFD6C57),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1F3265) : const Color(0xFFF5F7FF),
                          border: isDark ? null : Border.all(color: const Color(0xFFE2E2E3)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.message_outlined,
                          color: isDark ? Colors.white : const Color(0xFF001A51),
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Divider(color: isDark ? const Color(0xFF1F3265) : const Color(0xFFF0F2F5)),
              const SizedBox(height: 16),
              _buildInfoRow('Invoice Number', invoiceNumber, context),
              const SizedBox(height: 12),
              _buildInfoRow('Service', service, context),
              const SizedBox(height: 20),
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
                          color: Colors.white,
                          border: Border.all(color: isDark ? Colors.white : const Color(0xFFE2E2E3), width: 1),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          'Decline',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isDark ? Colors.white : const Color(0xFF717182),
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
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  Get.snackbar('View Details', 'Showing booking details');
                },
                child: const Center(
                  child: Text(
                    'View Details',
                    style: TextStyle(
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
      }
    );
  }

  Widget _buildInfoRow(String label, String value, BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final labelColor = isDark ? Colors.white : const Color(0xFF001A51);
    final valueColor = isDark ? const Color(0xFFE2E2E3) : const Color(0xFF717182);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 140,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: labelColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                ':',
                style: TextStyle(
                  color: labelColor,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}