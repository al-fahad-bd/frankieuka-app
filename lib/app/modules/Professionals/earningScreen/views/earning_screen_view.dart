import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:lavishly/app/modules/Professionals/earningScreen/controllers/earning_screen_controller.dart';
import 'package:lavishly/app/modules/Professionals/earningScreen/model/earning_model.dart';
import 'package:lavishly/core/utils/utils.dart';
import '../../homeScreen/views/widgets/appbare.dart';

class EarningScreenView extends GetView<EarningScreenController> {
  const EarningScreenView({super.key});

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
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                final earningData = controller.earningData.value;
                final summary = earningData?.data?.summary;
                final recentEarnings = earningData?.data?.recentEarnings ?? [];

                return RefreshIndicator(
                  onRefresh: () => controller.fetchEarnings(showLoader: false),
                  color: const Color(0xFFCCA76A),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Balance Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF1F3265)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: isDark
                                ? []
                                : [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.05,
                                      ),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                'Available Balance',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF00B546),
                                  fontSize: 16,
                                  fontFamily: 'Urbanist',
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.50,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                _formatAmountOnly(summary?.availableBalance),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: isDark
                                      ? Colors.white
                                      : const Color(0xFF001A51),
                                  fontSize: 28,
                                  fontFamily: 'Urbanist',
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.50,
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // This Month Section
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF1F3265)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: isDark
                                ? null
                                : Border.all(color: const Color(0xFFE2E2E3)),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'This Month',
                                style: TextStyle(
                                  color: isDark
                                      ? Colors.white
                                      : const Color(0xFF001A51),
                                  fontSize: 16,
                                  fontFamily: 'Urbanist',
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.50,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Divider(
                                color: isDark
                                    ? const Color(0xFF323446)
                                    : const Color(0xFFF0F2F5),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'This Month Earning',
                                          style: TextStyle(
                                            color: isDark
                                                ? const Color(0xFFE2E2E3)
                                                : const Color(0xFF717182),
                                            fontSize: 14,
                                            fontFamily: 'Urbanist',
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: -0.50,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          _formatAmountOnly(
                                            summary?.thisMonthEarning,
                                          ),
                                          style: const TextStyle(
                                            color: Color(0xFF00B546),
                                            fontSize: 20,
                                            fontFamily: 'Urbanist',
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: -0.50,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Last Month',
                                          style: TextStyle(
                                            color: isDark
                                                ? const Color(0xFFE2E2E3)
                                                : const Color(0xFF717182),
                                            fontSize: 14,
                                            fontFamily: 'Urbanist',
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: -0.50,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          _formatAmountOnly(
                                            summary?.lastMonthEarning,
                                          ),
                                          style: TextStyle(
                                            color: isDark
                                                ? const Color(0xFFE2E2E3)
                                                : const Color(0xFF001A51),
                                            fontSize: 20,
                                            fontFamily: 'Urbanist',
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: -0.50,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Tab Selector
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isDark ? Colors.transparent : Colors.white,
                            border: Border.all(
                              color: isDark
                                  ? const Color(0xFF8E98FF)
                                  : const Color(0xFFE2E2E3),
                            ),
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => controller.switchTab(0),
                                  child: Container(
                                    height: 45,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: controller.selectedTab.value == 0
                                          ? const Color(0xFFCCA76A)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Recent Earning',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color:
                                              controller.selectedTab.value == 0
                                              ? Colors.white
                                              : (isDark
                                                    ? const Color(0xFF8E98FF)
                                                    : const Color(0xFF717182)),
                                          fontSize: 16,
                                          fontFamily: 'Urbanist',
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: -0.50,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => controller.switchTab(1),
                                  child: Container(
                                    height: 45,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: controller.selectedTab.value == 1
                                          ? const Color(0xFFCCA76A)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Payout History',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color:
                                              controller.selectedTab.value == 1
                                              ? Colors.white
                                              : (isDark
                                                    ? const Color(0xFF8E98FF)
                                                    : const Color(0xFF717182)),
                                          fontSize: 16,
                                          fontFamily: 'Urbanist',
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: -0.50,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Earnings List
                        if (controller.selectedTab.value == 0)
                          if (recentEarnings.isEmpty)
                            const Center(
                              child: Padding(
                                padding: EdgeInsets.all(40.0),
                                child: Text('No recent earnings found'),
                              ),
                            )
                          else
                            ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: recentEarnings.length,
                              separatorBuilder: (context, index) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                final earning = recentEarnings[index];
                                return _buildEarningCard(
                                  earning,
                                  summaryCurrency: summary?.currency,
                                );
                              },
                            )
                        else
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(40.0),
                              child: Text('Payout history coming soon'),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEarningCard(RecentEarnings earning, {String? summaryCurrency}) {
    final clientName = earning.client?.name ?? 'Unknown Client';
    final profileImage = earning.client?.profileImage;
    final amount = Utils.formatPrice(
      earning.totalAmount ?? earning.paidAmount ?? 0,
      earning.currency ?? summaryCurrency,
    );
    final date = _formatDate(earning.completedAt);
    final services = earning.services ?? [];

    return Builder(
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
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
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(bottom: 15),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isDark
                          ? const Color(0xFF1F3265)
                          : const Color(0xFFF0F2F5),
                      width: 1,
                    ),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: const Color(
                              0xFFCCA76A,
                            ).withValues(alpha: 0.2),
                            backgroundImage:
                                (profileImage != null &&
                                    profileImage.isNotEmpty)
                                ? NetworkImage(profileImage)
                                : null,
                            child:
                                (profileImage == null || profileImage.isEmpty)
                                ? Text(
                                    clientName.isNotEmpty
                                        ? clientName[0].toUpperCase()
                                        : 'C',
                                    style: const TextStyle(
                                      color: Color(0xFFCCA76A),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  )
                                : null,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  clientName,
                                  style: TextStyle(
                                    color: isDark
                                        ? Colors.white
                                        : const Color(0xFF001A51),
                                    fontSize: 18,
                                    fontFamily: 'Urbanist',
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.50,
                                  ),
                                ),
                                if (services.isNotEmpty) ...[
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: services
                                        .map(
                                          (s) => _buildServiceTag(s, context),
                                        )
                                        .toList(),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(
                          0xFF8E97FF,
                        ).withValues(alpha: isDark ? 1 : 0.2),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Text(
                        'Completed',
                        style: TextStyle(
                          color: isDark
                              ? const Color(0xFF000C2B)
                              : const Color(0xFF4B56D2),
                          fontSize: 14,
                          fontFamily: 'Urbanist',
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.50,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              /// Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    date,
                    style: TextStyle(
                      color: isDark
                          ? const Color(0xFFE2E2E3)
                          : const Color(0xFF717182),
                      fontSize: 14,
                      fontFamily: 'Urbanist',
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.50,
                    ),
                  ),
                  Text(
                    amount,
                    style: const TextStyle(
                      color: Color(0xFF00B546),
                      fontSize: 20,
                      fontFamily: 'Urbanist',
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.50,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildServiceTag(String text, BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(
          color: isDark ? const Color(0xFFC4C4C7) : const Color(0xFF001A51),
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isDark ? const Color(0xFFC4C4C7) : const Color(0xFF001A51),
          fontSize: 14,
          fontFamily: 'Urbanist',
          fontWeight: FontWeight.w500,
          letterSpacing: -0.50,
        ),
      ),
    );
  }

  // void _showWithdrawDialog(BuildContext context) {
  //   final TextEditingController amountController = TextEditingController();
  //   final isDark = Theme.of(context).brightness == Brightness.dark;

  //   Get.dialog(
  //     Dialog(
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  //       backgroundColor: isDark ? const Color(0xFF0E1836) : Colors.white,
  //       child: Padding(
  //         padding: const EdgeInsets.all(24.0),
  //         child: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text(
  //               'Withdraw Funds',
  //               style: TextStyle(
  //                 color: isDark ? Colors.white : const Color(0xFF001A51),
  //                 fontSize: 20,
  //                 fontFamily: 'Urbanist',
  //                 fontWeight: FontWeight.w700,
  //               ),
  //             ),
  //             const SizedBox(height: 16),
  //             Text(
  //               'Available: ${controller.earningData.value?.data?.summary?.availableBalance?.toStringAsFixed(2) ?? '0.00'}',
  //               style: TextStyle(
  //                 color: const Color(0xFF00B546),
  //                 fontSize: 14,
  //                 fontFamily: 'Urbanist',
  //                 fontWeight: FontWeight.w600,
  //               ),
  //             ),
  //             const SizedBox(height: 20),
  //             TextField(
  //               controller: amountController,
  //               keyboardType: TextInputType.number,
  //               style: TextStyle(color: isDark ? Colors.white : Colors.black),
  //               decoration: InputDecoration(
  //                 hintText: 'Enter amount',
  //                 hintStyle: TextStyle(
  //                   color: isDark ? Colors.white54 : Colors.grey,
  //                 ),

  //                 enabledBorder: OutlineInputBorder(
  //                   borderRadius: BorderRadius.circular(12),
  //                   borderSide: BorderSide(
  //                     color: isDark
  //                         ? const Color(0xFF1F3265)
  //                         : const Color(0xFFE2E2E3),
  //                   ),
  //                 ),
  //                 focusedBorder: OutlineInputBorder(
  //                   borderRadius: BorderRadius.circular(12),
  //                   borderSide: const BorderSide(color: Color(0xFFCCA76A)),
  //                 ),
  //               ),
  //             ),
  //             const SizedBox(height: 24),
  //             Row(
  //               children: [
  //                 Expanded(
  //                   child: TextButton(
  //                     onPressed: () => Get.back(),
  //                     child: Text(
  //                       'Cancel',
  //                       style: TextStyle(
  //                         color: isDark
  //                             ? Colors.white70
  //                             : const Color(0xFF717182),
  //                         fontFamily: 'Urbanist',
  //                         fontWeight: FontWeight.w600,
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //                 const SizedBox(width: 12),
  //                 Expanded(
  //                   child: Obx(
  //                     () => ElevatedButton(
  //                       onPressed: controller.isLoading.value
  //                           ? null
  //                           : () {
  //                               final amount = double.tryParse(
  //                                 amountController.text,
  //                               );
  //                               if (amount != null && amount > 0) {
  //                                 final balance =
  //                                     controller
  //                                         .earningData
  //                                         .value
  //                                         ?.data
  //                                         ?.summary
  //                                         ?.availableBalance ??
  //                                     0;
  //                                 if (amount > balance) {
  //                                   Get.snackbar(
  //                                     'Error',
  //                                     'Insufficient balance',
  //                                   );
  //                                   return;
  //                                 }
  //                                 Get.back();
  //                                 controller.payoutRequest(amount);
  //                               } else {
  //                                 Get.snackbar(
  //                                   'Error',
  //                                   'Please enter a valid amount',
  //                                 );
  //                               }
  //                             },
  //                       style: ElevatedButton.styleFrom(
  //                         backgroundColor: const Color(0xFFCCA76A),
  //                         shape: RoundedRectangleBorder(
  //                           borderRadius: BorderRadius.circular(25),
  //                         ),
  //                         padding: const EdgeInsets.symmetric(vertical: 12),
  //                       ),
  //                       child: controller.isLoading.value
  //                           ? const SizedBox(
  //                               height: 20,
  //                               width: 20,
  //                               child: CircularProgressIndicator(
  //                                 strokeWidth: 2,
  //                                 color: Colors.white,
  //                               ),
  //                             )
  //                           : const Text(
  //                               'Withdraw',
  //                               style: TextStyle(
  //                                 color: Colors.white,
  //                                 fontFamily: 'Urbanist',
  //                                 fontWeight: FontWeight.w700,
  //                               ),
  //                             ),
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  String _formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty || dateStr == 'N/A') return 'N/A';
    try {
      final dateTime = DateTime.parse(dateStr).toLocal();
      return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
    } catch (e) {
      return dateStr;
    }
  }

  String _formatAmountOnly(num? value) {
    if (value == null) return '0';
    return (value % 1 == 0)
        ? value.toInt().toString()
        : value.toStringAsFixed(2);
  }
}
