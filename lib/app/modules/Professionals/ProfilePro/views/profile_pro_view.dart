import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../shared_widgets/hexagon_avator.dart';
import '../controllers/profile_pro_controller.dart';


class ProfileProView extends GetView<ProfileProController> {
  ProfileProView({super.key});
final controller = Get.put(ProfileProController());
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF000C2B) : const Color(0xFFFBFBFB),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                   Expanded(
                    child: Text(
                      'Profile',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isDark ? const Color(0xFFCCA76A) : const Color(0xFF001A51),
                        fontSize: 20,
                        fontFamily: 'Urbanist',
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.50,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    // Profile Image
                    SizedBox(
                      height: 136,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Hexagon Avatar
                          Center(
                            child: HexagonAvatar(
                              imageUrl: 'assets/images/profile.png',
                              isAsset: true,
                              borderColor: AppColors.primaryColor,
                              borderWidth: 2,
                              radius: 8,
                              innerPadding: 8,
                            ),
                          ),
                          // Plus Button
                          Positioned(
                            bottom: 3,
                            child: Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: const Color(0xFFCCA76A),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Center(
                                child: Text(
                                  '+',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 32,
                                    fontWeight: FontWeight.w500,
                                    height: 1,
                                    letterSpacing: -0.50,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Verified Badge
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0x1900C950) : const Color(0xFFE7F9EE),
                        border: Border.all(
                          width: 1,
                          color: const Color(0xFF00C950),
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.verified,
                            color: Color(0xFF00C950),
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          const Text(
                            'Verified',
                            style: TextStyle(
                              color: Color(0xFF00C950),
                              fontSize: 14,
                              fontFamily: 'Urbanist',
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.50,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Tab Selector
                    Container(
                      height: 40,
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1,
                          color: isDark ? const Color(0xFFCCA76A) : const Color(0xFFE2E2E3),
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Obx(() => Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => controller.switchTab(0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: controller.selectedTab.value == 0
                                      ? const Color(0xFFCCA76A)
                                      : Colors.transparent,
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(7),
                                    bottomLeft: Radius.circular(7),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    'Basic info',
                                    style: TextStyle(
                                      color: controller.selectedTab.value == 0
                                          ? Colors.white
                                          : (isDark ? Colors.white : const Color(0xFF001A51)),
                                      fontSize: 14,
                                      fontFamily: 'Urbanist',
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => controller.switchTab(1),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: controller.selectedTab.value == 1
                                      ? const Color(0xFFCCA76A)
                                      : Colors.transparent,
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(7),
                                    bottomRight: Radius.circular(7),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    'Portfolio',
                                    style: TextStyle(
                                      color: controller.selectedTab.value == 1
                                          ? Colors.white
                                          : (isDark ? Colors.white : const Color(0xFF001A51)),
                                      fontSize: 14,
                                      fontFamily: 'Urbanist',
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )),
                    ),

                    const SizedBox(height: 16),

                    // Content based on selected tab
                    Obx(() {
                      if (controller.selectedTab.value == 0) {
                        // Basic Info Tab
                        return Column(
                          children: [
                            _buildProfileField('Name', 'Jessica Martinez'),
                            _buildProfileField('Expertise', 'Eyelash Specialists'),
                            _buildProfileField('Contact number', '(316) 555-0116'),
                            _buildProfileField('Email', 'nathan.roberts@example.com'),
                            _buildProfileField('House address', '4517 Washington Ave. Manchester, Kentucky 39495'),
                            _buildProfileField('Studio address', '2972 Westheimer Rd. Santa Ana, Illinois 85486'),
                            _buildProfileField('Gender', 'Male'),
                            _buildServiceLocationsField(),
                            _buildProfileField('Service start from', '\$50'),
                            const SizedBox(height: 20),
                             Row(
                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               children: [
                                 Text(
                                   'App Theme',
                                   style: TextStyle(
                                     color: isDark ? Colors.white : const Color(0xFF001A51),
                                     fontSize: 16,
                                     fontFamily: 'Urbanist',
                                     fontWeight: FontWeight.w600,
                                     letterSpacing: -0.50,
                                   ),
                                 ),
                                 Obx(() => Container(
                                   padding: const EdgeInsets.all(4),
                                   decoration: BoxDecoration(
                                     color: isDark ? const Color(0xFF1F3265) : const Color(0xFFF0F2F5),
                                     borderRadius: BorderRadius.circular(30),
                                     border: isDark ? null : Border.all(color: const Color(0xFFE2E2E3)),
                                   ),
                                   child: Row(
                                     children: [
                                       _buildThemeOption('Light', !controller.isDarkMode.value, () => controller.toggleTheme(false), context),
                                       _buildThemeOption('Dark', controller.isDarkMode.value, () => controller.toggleTheme(true), context),
                                     ],
                                   ),
                                 )),
                               ],
                             ),
                            const SizedBox(height: 30),
                            // Logout Button
                            GestureDetector(
                              onTap: () => controller.logout(),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFD6C57),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  'Logout',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.50,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      } else {
                        // Portfolio Tab
                        return _buildPortfolioContent();
                      }
                    }),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileField(String label, String value) {
    return Builder(
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 1,
                color: isDark ? const Color(0xFF1F3265) : const Color(0xFFE2E2E3),
              ),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        color: isDark ? Colors.white : const Color(0xFF001A51),
                        fontSize: 14,
                        fontFamily: 'Urbanist',
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.50,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      value,
                      style: TextStyle(
                        color: isDark ? const Color(0xFFC4C4C7) : const Color(0xFF717182),
                        fontSize: 15,
                        fontFamily: 'Urbanist',
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.50,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => _showEditDialog(label, value),
                child: Icon(
                  Icons.edit_note_rounded,
                  color: isDark ? const Color(0xFFCCA76A) : const Color(0xFF001A51),
                  size: 24,
                ),
              ),
            ],
          ),
        );
      }
    );
  }

  void _showEditDialog(String label, String currentValue) {
    final TextEditingController textController = TextEditingController(text: currentValue);
    
    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: 337,
          padding: const EdgeInsets.all(10),
          decoration: ShapeDecoration(
            color: const Color(0xFF1F3265),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFFE6ECFF),
                    fontSize: 16,
                    fontFamily: 'Black Sans',
                    fontWeight: FontWeight.w600,
                    height: 1.20,
                    letterSpacing: 0.03,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: ShapeDecoration(
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(
                      width: 1,
                      color: Color(0xFFE6ECFF),
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                child: TextField(
                  controller: textController,
                  style: const TextStyle(
                    color: Color(0xFFC4C4C7),
                    fontSize: 16,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,
                    height: 1.40,
                    letterSpacing: 0.03,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: ShapeDecoration(
                          color: const Color(0xFFCCCCCC),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                        ),
                        child: const Text(
                          'Cancel',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF0B1C3D),
                            fontSize: 16,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w500,
                            height: 1.40,
                            letterSpacing: 0.03,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        // Save logic here
                        Get.back();
                        Get.snackbar('Success', '$label updated to ${textController.text}');
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: ShapeDecoration(
                          color: const Color(0xFFCCA76A),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                        ),
                        child: const Text(
                          'Save',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontFamily: 'Urbanist',
                            fontWeight: FontWeight.w500,
                            height: 1.40,
                            letterSpacing: 0.03,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildServiceLocationsField() {
    return Builder(
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final textColor = isDark ? Colors.white : const Color(0xFF001A51);
        
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 1,
                color: isDark ? const Color(0xFF1F3265) : const Color(0xFFE2E2E3),
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Service Locations',
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                  fontFamily: 'Urbanist',
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.50,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.check_circle_outline_rounded,
                            color: isDark ? Colors.white : const Color(0xFF001A51),
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'My Studio',
                            style: TextStyle(
                              color: textColor,
                              fontSize: 15,
                              fontFamily: 'Urbanist',
                              fontWeight: FontWeight.w500,
                              letterSpacing: -0.50,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.check_circle_outline_rounded,
                            color: isDark ? Colors.white : const Color(0xFF001A51),
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Client Location',
                            style: TextStyle(
                              color: textColor,
                              fontSize: 15,
                              fontFamily: 'Urbanist',
                              fontWeight: FontWeight.w500,
                              letterSpacing: -0.50,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Icon(
                      Icons.edit_note_rounded,
                      color: isDark ? const Color(0xFFCCA76A) : const Color(0xFF001A51),
                      size: 24,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }
    );
  }

  Widget _buildPortfolioContent() {
    final List<String> portfolioImages = [
      'assets/images/image1.png',
      'assets/images/image2.png',
      'assets/images/image3.png',
      'assets/images/image4.png',
      'assets/images/image5.png',
      'assets/images/image6.png',
      'assets/images/image7.png',
      'assets/images/image8.png',
      'assets/images/image9.png',
      'assets/images/image10.png',
    ];

    return Column(
      children: [
        // Add New Photo Button
        GestureDetector(
          onTap: () {
            // Add photo logic
            Get.snackbar('Info', 'Add new photo functionality');
          },
          child: Builder(
            builder: (context) {
              final isDark = Theme.of(context).brightness == Brightness.dark;
              return CustomPaint(
                painter: DashedBorderPainter(
                  color: const Color(0xFFCCA76A),
                  strokeWidth: 2,
                  dashWidth: 10,
                  dashSpace: 5,
                  borderRadius: 40,
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.transparent : Colors.white,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add,
                        color: Color(0xFFCCA76A),
                        size: 24,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Add New Photo',
                        style: TextStyle(
                          color: Color(0xFFCCA76A),
                          fontSize: 16,
                          fontFamily: 'Urbanist',
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.50,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
          ),
        ),
        const SizedBox(height: 16),

        // Portfolio Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.85,
          ),
          itemCount: portfolioImages.length,
          itemBuilder: (context, index) {
            return _buildPortfolioItem(
              portfolioImages[index],
              index == 0, // First item shows size overlay
            );
          },
        ),
      ],
    );
  }

  Widget _buildPortfolioItem(String imagePath, bool showSizeOverlay) {
    return Builder(
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0E1836) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              width: 1,
              color: isDark ? const Color(0xFF1F3265) : const Color(0xFFE2E2E3),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Image
                Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                ),
                
    
                // Delete Icon
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () {
                      // Delete logic
                      Get.snackbar('Delete', 'Delete photo functionality');
                    },
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.delete_outline_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildThemeOption(String label, bool isSelected, VoidCallback onTap, BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFCCA76A) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : (isDark ? const Color(0xFF8E98FF) : const Color(0xFF717182)),
            fontSize: 14,
            fontFamily: 'Urbanist',
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

// Custom Painter for Dashed Border
class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashSpace;
  final double borderRadius;

  DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashWidth,
    required this.dashSpace,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(borderRadius),
      ));

    final dashPath = _createDashedPath(path, dashWidth, dashSpace);
    canvas.drawPath(dashPath, paint);
  }

  Path _createDashedPath(Path source, double dashWidth, double dashSpace) {
    final Path dest = Path();
    for (final PathMetric metric in source.computeMetrics()) {
      double distance = 0.0;
      bool draw = true;
      while (distance < metric.length) {
        final double length = draw ? dashWidth : dashSpace;
        if (distance + length > metric.length) {
          if (draw) {
            dest.addPath(
              metric.extractPath(distance, metric.length),
              Offset.zero,
            );
          }
          break;
        } else {
          if (draw) {
            dest.addPath(
              metric.extractPath(distance, distance + length),
              Offset.zero,
            );
          }
          distance += length;
          draw = !draw;
        }
      }
    }
    return dest;
  }

  @override
  bool shouldRepaint(DashedBorderPainter oldDelegate) {
    return color != oldDelegate.color ||
        strokeWidth != oldDelegate.strokeWidth ||
        dashWidth != oldDelegate.dashWidth ||
        dashSpace != oldDelegate.dashSpace ||
        borderRadius != oldDelegate.borderRadius;
  }
}
