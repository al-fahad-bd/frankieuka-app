// import 'package:flutter/material.dart';
// import 'package:frankieuka/app/modules/Professionals/settingpro/controllers/settingpro_controller.dart';
// import 'package:get/get.dart';

// import '../../homeScreen/views/widgets/appbare.dart';

// class SettingproView extends GetView<SettingproController> {
//   SettingproView({super.key});
//   @override
//   final controller = Get.put(SettingproController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF000C2B),
//       body: SafeArea(
//         child: Column(
//           children: [
//             HomeHeaderWidget(),
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(8),
//                 child: Center(
//                   child: SizedBox(
//                     width: 360,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Account Section
//                         const SizedBox(height: 16),
//                         const Text(
//                           'Account',
//                           style: TextStyle(
//                             color: Color(0xFFC4C4C7),
//                             fontSize: 16,
//                             fontWeight: FontWeight.w500,
//                             letterSpacing: -0.50,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         _buildAccountItem(
//                           iconAsset: 'assets/icons/passwordkey.png',
//                           title: 'Change password',
//                           onTap: () {},
//                         ),
//                         const SizedBox(height: 8),
//                         _buildAccountItem(
//                           iconAsset: 'assets/icons/payment.png',
//                           title: 'Payment Methods',
//                           onTap: () {},
//                         ),

//                         // Notification Section
//                         const SizedBox(height: 16),
//                         const Text(
//                           'Notification',
//                           style: TextStyle(
//                             color: Color(0xFFC4C4C7),
//                             fontSize: 16,
//                             fontWeight: FontWeight.w500,
//                             letterSpacing: -0.50,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Container(
//                           width: double.infinity,
//                           padding: const EdgeInsets.all(10),
//                           decoration: BoxDecoration(
//                             color: const Color(0xFF1F3265),
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: Column(
//                             children: [
//                               Obx(
//                                 () => _buildNotificationItem(
//                                   icon: Icons.notifications_outlined,
//                                   title: 'Push Notifications',
//                                   value: controller.pushNotifications.value,
//                                   onChanged: (val) =>
//                                       controller.togglePushNotifications(),
//                                 ),
//                               ),
//                               const SizedBox(height: 12),
//                               Obx(
//                                 () => _buildNotificationItem(
//                                   icon: Icons.notifications_outlined,
//                                   title: 'Booking Alerts',
//                                   value: controller.bookingAlerts.value,
//                                   onChanged: (val) =>
//                                       controller.toggleBookingAlerts(),
//                                 ),
//                               ),
//                               const SizedBox(height: 12),
//                               Obx(
//                                 () => _buildNotificationItem(
//                                   icon: Icons.notifications_outlined,
//                                   title: 'Payment Alerts',
//                                   value: controller.paymentAlerts.value,
//                                   onChanged: (val) =>
//                                       controller.togglePaymentAlerts(),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         // Support Section
//                         const SizedBox(height: 16),
//                         const Text(
//                           'Support',
//                           style: TextStyle(
//                             color: Color(0xFFC4C4C7),
//                             fontSize: 16,
//                             fontWeight: FontWeight.w500,
//                             letterSpacing: -0.50,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Container(
//                           width: double.infinity,
//                           padding: const EdgeInsets.all(10),
//                           decoration: BoxDecoration(
//                             color: const Color(0xFF1F3265),
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: Column(
//                             children: [
//                               _buildSupportItem(
//                                 icon: Icons.support_agent_outlined,
//                                 title: 'Contact Support',
//                                 onTap: () {},
//                               ),
//                               const SizedBox(height: 12),
//                               _buildSupportItem(
//                                 iconAsset: 'assets/icons/privacypolicy.png',
//                                 title: 'Privacy Policy',
//                                 onTap: () {},
//                               ),
//                             ],
//                           ),
//                         ),

//                         // Logout Button
//                         const SizedBox(height: 16),
//                         GestureDetector(
//                           onTap: () {
//                             // Show logout confirmation dialog
//                             _showLogoutDialog(context);
//                           },
//                           child: Container(
//                             width: double.infinity,
//                             padding: const EdgeInsets.all(10),
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 width: 1,
//                                 color: const Color(0xFFFD6C57),
//                               ),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Row(
//                                   children: [
//                                     Image.asset(
//                                       'assets/icons/logouticon.png',
//                                       width: 24,
//                                       height: 24,
//                                     ),
//                                     const SizedBox(width: 8),
//                                     const Text(
//                                       'Logout',
//                                       style: TextStyle(
//                                         color: Color(0xFFFD6C57),
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.w500,
//                                         letterSpacing: -0.50,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 const Icon(
//                                   Icons.arrow_forward_ios,
//                                   color: Color(0xFFFD6C57),
//                                   size: 20,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildAccountItem({
//     String? iconAsset,
//     IconData? icon,
//     required String title,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(10),
//         decoration: BoxDecoration(
//           color: const Color(0xFF1F3265),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Row(
//               children: [
//                 iconAsset != null
//                     ? Image.asset(iconAsset, width: 24, height: 24)
//                     : Icon(icon!, color: Colors.white, size: 24),
//                 const SizedBox(width: 8),
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                     letterSpacing: -0.50,
//                   ),
//                 ),
//               ],
//             ),
//             const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildNotificationItem({
//     required IconData icon,
//     required String title,
//     required bool value,
//     required Function(bool) onChanged,
//   }) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Row(
//           children: [
//             Icon(icon, color: Colors.white, size: 24),
//             const SizedBox(width: 8),
//             Text(
//               title,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w500,
//                 letterSpacing: -0.50,
//               ),
//             ),
//           ],
//         ),
//         _buildCustomSwitch(value, onChanged),
//       ],
//     );
//   }

//   Widget _buildCustomSwitch(bool value, Function(bool) onChanged) {
//     return GestureDetector(
//       onTap: () => onChanged(!value),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         width: 44,
//         height: 29,
//         padding: const EdgeInsets.all(4),
//         decoration: BoxDecoration(
//           color: value ? const Color(0xFF00C950) : const Color(0xFF666666),
//           borderRadius: BorderRadius.circular(15),
//         ),
//         child: AnimatedAlign(
//           duration: const Duration(milliseconds: 200),
//           alignment: value ? Alignment.centerRight : Alignment.centerLeft,
//           child: Container(
//             width: 21,
//             height: 21,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               shape: BoxShape.circle,
//               border: Border.all(width: 1, color: const Color(0xFFE5E5E5)),
//               boxShadow: const [
//                 BoxShadow(
//                   color: Color(0x19000000),
//                   blurRadius: 4,
//                   offset: Offset(1, 1),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSupportItem({
//     String? iconAsset,
//     IconData? icon,
//     required String title,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               iconAsset != null
//                   ? Image.asset(iconAsset, width: 24, height: 24)
//                   : Icon(icon!, color: Colors.white, size: 24),
//               const SizedBox(width: 8),
//               Text(
//                 title,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w500,
//                   letterSpacing: -0.50,
//                 ),
//               ),
//             ],
//           ),
//           const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 20),
//         ],
//       ),
//     );
//   }

//   void _showLogoutDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           backgroundColor: const Color(0xFF1F3265),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           title: const Text(
//             'Logout',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 20,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           content: const Text(
//             'Are you sure you want to logout?',
//             style: TextStyle(color: Color(0xFFC4C4C7), fontSize: 16),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: const Text(
//                 'Cancel',
//                 style: TextStyle(
//                   color: Color(0xFFCCA76A),
//                   fontSize: 16,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//             TextButton(
//               onPressed: () {
//                 // Close dialog first
//                 Navigator.of(context).pop();

//                 // Call logout method from controller
//                 controller.logout();
//               },
//               child: const Text(
//                 'Logout',
//                 style: TextStyle(
//                   color: Color(0xFFFD6C57),
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
