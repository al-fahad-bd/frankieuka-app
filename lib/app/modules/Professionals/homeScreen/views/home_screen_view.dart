import 'package:flutter/material.dart';
import 'package:frankieuka/app/modules/Professionals/homeScreen/controllers/home_screen_controller.dart';
import 'package:frankieuka/app/modules/Professionals/homeScreen/views/widgets/appbare.dart';
import 'package:get/get.dart';

import '../../../parent_screen/controllers/parent_screen_controller.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  const HomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF000C2B)
          : const Color(0xFFFBFBFB),
      body: SafeArea(
        child: Obx(
          () => Stack(
            children: [
              Column(
                children: [
                  const HomeHeaderWidget(),
                  // Main Content
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () => controller.onRefresh(),
                      color: const Color(0xFFCCA76A),
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Obx(() {
                              final stats =
                                  controller.dashboardData.value?.data?.stats;
                              return Row(
                                children: [
                                  Expanded(
                                    child: _buildStatCard(
                                      icon: Icons.access_time,
                                      iconBgColor: const Color(0x19FFFFFF),
                                      value: '${stats?.pendingCount ?? 0}',
                                      valueColor: const Color(0xFFFD6C57),
                                      label: 'Pending Request',
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: _buildStatCard(
                                      icon: Icons.calendar_today,
                                      iconBgColor: const Color(0x198E97FF),
                                      value:
                                          '${stats?.todaysBookingCount ?? 0}',
                                      valueColor: const Color(0xFF8E98FF),
                                      label: 'Today\'s Booking',
                                    ),
                                  ),
                                ],
                              );
                            }),
                            const SizedBox(height: 16),

                            // Stats Cards Row 2
                            Obx(() {
                              final profile = controller
                                  .myProfile
                                  .value
                                  ?.data
                                  ?.professionalProfile;
                              return Row(
                                children: [
                                  Expanded(
                                    child: _buildStatCard(
                                      icon: Icons.attach_money,
                                      iconBgColor: const Color(0x1900C950),
                                      value: '${profile?.earnings ?? 0}',
                                      valueColor: const Color(0xFF00C950),
                                      label: 'Total Earning',
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: _buildStatCard(
                                      icon: Icons.star,
                                      iconBgColor: const Color(0x19CCA76A),
                                      value: '${profile?.rating ?? 0.0}',
                                      valueColor: const Color(0xFFCCA76A),
                                      label: 'Rating',
                                    ),
                                  ),
                                ],
                              );
                            }),
                            const SizedBox(height: 20),

                            // Quick Action Section
                            // Text(
                            //   'Quick Action',
                            //   style: TextStyle(
                            //     color: isDark
                            //         ? Colors.white
                            //         : const Color(0xFF001A51),
                            //     fontSize: 16,
                            //     fontFamily: 'Urbanist',
                            //     fontWeight: FontWeight.w600,
                            //     letterSpacing: -0.50,
                            //   ),
                            // ),
                            // const SizedBox(height: 14),

                            // Quick Action Cards
                            // Row(
                            //   crossAxisAlignment: CrossAxisAlignment.end,
                            //   children: [
                            //     Expanded(
                            //       child: Container(
                            //         padding: const EdgeInsets.all(10),
                            //         decoration: BoxDecoration(
                            //           color: isDark
                            //               ? const Color(0xFF1F3265)
                            //               : Colors.white,
                            //           borderRadius: BorderRadius.circular(16),
                            //           boxShadow: isDark
                            //               ? []
                            //               : [
                            //                   BoxShadow(
                            //                     color: Colors.black.withOpacity(
                            //                       0.05,
                            //                     ),
                            //                     blurRadius: 10,
                            //                     offset: const Offset(0, 4),
                            //                   ),
                            //                 ],
                            //         ),
                            //         child: Column(
                            //           children: [
                            //             Container(
                            //               padding: const EdgeInsets.all(10),
                            //               decoration: BoxDecoration(
                            //                 color: isDark
                            //                     ? const Color(0xFF000C2B)
                            //                     : const Color(0xFFF5F7FF),
                            //                 borderRadius: BorderRadius.circular(
                            //                   35,
                            //                 ),
                            //               ),
                            //               child: Image.asset(
                            //                 'assets/icons/mans.png',
                            //                 width: 32,
                            //                 height: 32,
                            //                 color: isDark
                            //                     ? Colors.white
                            //                     : const Color(0xFF001A51),
                            //               ),
                            //             ),
                            //             const SizedBox(height: 8),
                            //             Text(
                            //               '5 New',
                            //               style: TextStyle(
                            //                 color: isDark
                            //                     ? const Color(0xFF8E98FF)
                            //                     : const Color(0xFF717182),
                            //                 fontSize: 16,
                            //                 fontFamily: 'Urbanist',
                            //                 fontWeight: FontWeight.w400,
                            //                 letterSpacing: -0.50,
                            //               ),
                            //             ),
                            //             const SizedBox(height: 12),
                            //             GestureDetector(
                            //               onTap: () {
                            //                 Get.find<ParentScreenController>()
                            //                     .changeIndex(1);
                            //               },
                            //               child: Container(
                            //                 width: double.infinity,
                            //                 padding: const EdgeInsets.all(10),
                            //                 decoration: BoxDecoration(
                            //                   border: Border.all(
                            //                     color: isDark
                            //                         ? Colors.white
                            //                         : const Color(0xFFCCA76A),
                            //                     width: 1,
                            //                   ),
                            //                   borderRadius:
                            //                       BorderRadius.circular(25),
                            //                 ),
                            //                 child: Text(
                            //                   'View request',
                            //                   textAlign: TextAlign.center,
                            //                   style: TextStyle(
                            //                     color: isDark
                            //                         ? Colors.white
                            //                         : const Color(0xFFCCA76A),
                            //                     fontSize: 14,
                            //                     fontFamily: 'Urbanist',
                            //                     fontWeight: FontWeight.w600,
                            //                     letterSpacing: -0.50,
                            //                   ),
                            //                 ),
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //     ),
                            //     const SizedBox(width: 16),
                            //     Expanded(
                            //       child: Container(
                            //         padding: const EdgeInsets.all(10),
                            //         decoration: BoxDecoration(
                            //           color: isDark
                            //               ? const Color(0xFF1F3265)
                            //               : Colors.white,
                            //           borderRadius: BorderRadius.circular(16),
                            //           boxShadow: isDark
                            //               ? []
                            //               : [
                            //                   BoxShadow(
                            //                     color: Colors.black.withOpacity(
                            //                       0.05,
                            //                     ),
                            //                     blurRadius: 10,
                            //                     offset: const Offset(0, 4),
                            //                   ),
                            //                 ],
                            //         ),
                            //         child: Column(
                            //           mainAxisAlignment:
                            //               MainAxisAlignment.spaceBetween,
                            //           children: [
                            //             Container(
                            //               padding: const EdgeInsets.all(10),
                            //               decoration: BoxDecoration(
                            //                 color: isDark
                            //                     ? const Color(0xFF000C2B)
                            //                     : const Color(0xFFF5F7FF),
                            //                 borderRadius: BorderRadius.circular(
                            //                   35,
                            //                 ),
                            //               ),
                            //               child: Image.asset(
                            //                 'assets/icons/servicepro.png',
                            //                 width: 32,
                            //                 height: 32,
                            //                 color: isDark
                            //                     ? Colors.white
                            //                     : const Color(0xFF001A51),
                            //               ),
                            //             ),
                            //             const SizedBox(height: 8),
                            //             Text(
                            //               '5 New',
                            //               style: TextStyle(
                            //                 color: isDark
                            //                     ? const Color(0xFF8E98FF)
                            //                     : const Color(0xFF717182),
                            //                 fontSize: 16,
                            //                 fontFamily: 'Urbanist',
                            //                 fontWeight: FontWeight.w400,
                            //                 letterSpacing: -0.50,
                            //               ),
                            //             ),
                            //             const SizedBox(height: 12),
                            //             GestureDetector(
                            //               onTap: () {
                            //                 Get.find<ParentScreenController>()
                            //                     .changeIndex(1);
                            //               },
                            //               child: Container(
                            //                 width: double.infinity,
                            //                 padding: const EdgeInsets.all(10),
                            //                 decoration: BoxDecoration(
                            //                   border: Border.all(
                            //                     color: isDark
                            //                         ? Colors.white
                            //                         : const Color(0xFFCCA76A),
                            //                     width: 1,
                            //                   ),
                            //                   borderRadius:
                            //                       BorderRadius.circular(25),
                            //                 ),
                            //                 child: Text(
                            //                   'Manage Services',
                            //                   textAlign: TextAlign.center,
                            //                   style: TextStyle(
                            //                     color: isDark
                            //                         ? Colors.white
                            //                         : const Color(0xFFCCA76A),
                            //                     fontSize: 14,
                            //                     fontFamily: 'Urbanist',
                            //                     fontWeight: FontWeight.w600,
                            //                     letterSpacing: -0.50,
                            //                   ),
                            //                 ),
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //     ),
                            //   ],
                            // ),
                            const SizedBox(height: 12),

                            // Pending Requests Section
                            Row(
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
                                    letterSpacing: -0.50,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Get.find<ParentScreenController>()
                                        .changeIndex(1);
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
                            Obx(() {
                              final pendingBookings =
                                  controller
                                      .dashboardData
                                      .value
                                      ?.data
                                      ?.bookings
                                      ?.pending
                                      ?.data ??
                                  [];
                              if (pendingBookings.isEmpty) {
                                return const Center(
                                  child: Padding(
                                    padding: EdgeInsets.all(20.0),
                                    child: Text("No pending requests"),
                                  ),
                                );
                              }
                              return ListView.separated(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: pendingBookings.length,
                                separatorBuilder: (context, index) =>
                                    const SizedBox(height: 16),
                                itemBuilder: (context, index) {
                                  final booking = pendingBookings[index];
                                  return _buildPendingBookingCard(
                                    name: booking.client?.name ?? 'Unknown',
                                    date: booking.scheduledAt ?? '',
                                    invoiceNumber: booking.invoiceNumber ?? '',
                                    service:
                                        booking.services
                                            ?.map((e) => e.title)
                                            .join(", ") ??
                                        '',
                                    imagePath:
                                        booking.client?.profileImage ??
                                        'assets/images/profile.png',
                                    bookingId: booking.id ?? "",
                                  );
                                },
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (controller.isLoading.value)
                Container(
                  color: Colors.black.withOpacity(0.3),
                  child: const Center(child: CircularProgressIndicator()),
                ),
            ],
          ),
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
                  color: isDark
                      ? const Color(0xFFE2E2E3)
                      : const Color(0xFF717182),
                  fontSize: 16,
                  fontFamily: 'Urbanist',
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.50,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPendingBookingCard({
    required String name,
    required String date,
    required String invoiceNumber,
    required String service,
    required String imagePath,
    required String bookingId,
  }) {
    return Builder(
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0E1836) : Colors.white,
            border: Border.all(
              color: isDark ? const Color(0xFF1F3265) : const Color(0xFFE2E2E3),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundImage: imagePath.startsWith('http')
                              ? NetworkImage(imagePath)
                              : AssetImage(imagePath) as ImageProvider,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: TextStyle(
                                  color: isDark
                                      ? const Color(0xFFE2E2E3)
                                      : const Color(0xFF001A51),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                date,
                                style: TextStyle(
                                  color: isDark
                                      ? const Color(0xFFE2E2E3)
                                      : const Color(0xFF717182),
                                  fontSize: 16,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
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
                          color: const Color(
                            0xFFFFA575,
                          ).withOpacity(isDark ? 1 : 0.2),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Text(
                          'Pending',
                          style: TextStyle(
                            color: isDark
                                ? const Color(0xFF000C2B)
                                : const Color(0xFFFD6C57),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Container(
                      //   padding: const EdgeInsets.all(8),
                      //   decoration: BoxDecoration(
                      //     color: isDark
                      //         ? const Color(0xFF1F3265)
                      //         : const Color(0xFFF5F7FF),
                      //     border: isDark
                      //         ? null
                      //         : Border.all(color: const Color(0xFFE2E2E3)),
                      //     borderRadius: BorderRadius.circular(8),
                      //   ),
                      //   child: Icon(
                      //     Icons.message_outlined,
                      //     color: isDark
                      //         ? Colors.white
                      //         : const Color(0xFF001A51),
                      //     size: 20,
                      //   ),
                      // ),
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
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (bookingId.isNotEmpty) {
                          controller.acceptBooking(bookingId);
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
                        if (bookingId.isNotEmpty) {
                          controller.declineBooking(bookingId);
                        }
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
              const SizedBox(height: 16),
              // GestureDetector(
              //   onTap: () {
              //     Get.snackbar('View Details', 'Showing booking details');
              //   },
              //   child: const Center(
              //     child: Text(
              //       'View Details',
              //       style: TextStyle(
              //         color: Color(0xFFCCA76A),
              //         fontSize: 16,
              //         fontFamily: 'Urbanist',
              //         fontWeight: FontWeight.w700,
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        );
      },
    );
  }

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
