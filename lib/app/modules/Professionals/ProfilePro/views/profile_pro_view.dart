import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../shared_widgets/circle_avator.dart';
import 'package:lavishly/core/constants/api_fields.dart';
import 'package:lavishly/app/modules/Professionals/ProfilePro/controllers/profile_pro_controller.dart';

class ProfileProView extends GetView<ProfileProController> {
  const ProfileProView({super.key});
  // Use the controller provided by the binding
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF000C2B)
          : const Color(0xFFFBFBFB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: SafeArea(
        child: Obx(
          () => Stack(
            children: [
              Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () => Get.back(),
                                child: Icon(
                                  Icons.arrow_back_ios,
                                  color: isDark
                                      ? const Color(0xFFCCA76A)
                                      : const Color(0xFF001A51),
                                  size: 28,
                                ),
                              ),
                              Text(
                                'Profile',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: isDark
                                      ? const Color(0xFFCCA76A)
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
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          // Profile Image
                          Obx(() {
                            final data = controller.myProfile.value?.data;
                            return Column(
                              children: [
                                SizedBox(
                                  height: 140,
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      // Circle Avatar
                                      Center(
                                        child: CircleAvator(
                                          imageUrl:
                                              data?.profileImage ??
                                              'assets/images/profile.png',
                                          isAsset: data?.profileImage == null,
                                          borderColor: AppColors.primaryColor,
                                          borderWidth: 2,
                                          innerPadding: 5,
                                        ),
                                      ),
                                      // Plus Button
                                      Positioned(
                                        bottom: 3,
                                        child: GestureDetector(
                                          onTap: () => controller.pickImage(),
                                          child: Container(
                                            width: 34,
                                            height: 34,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFCCA76A),
                                              borderRadius:
                                                  BorderRadius.circular(8),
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
                                      ),
                                    ],
                                  ),
                                ),

                                // Verified Badge
                                const SizedBox(height: 12),
                                if (data?.isVerified ?? false)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? const Color(0x1900C950)
                                          : const Color(0xFFE7F9EE),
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
                              ],
                            );
                          }),

                          const SizedBox(height: 20),

                          // Tab Selector
                          Container(
                            height: 40,
                            decoration: BoxDecoration(
                              border: Border.all(
                                width: 1,
                                color: isDark
                                    ? const Color(0xFFCCA76A)
                                    : const Color(0xFFE2E2E3),
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Obx(
                              () => Row(
                                children: [
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () => controller.switchTab(0),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color:
                                              controller.selectedTab.value == 0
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
                                              color:
                                                  controller
                                                          .selectedTab
                                                          .value ==
                                                      0
                                                  ? Colors.white
                                                  : (isDark
                                                        ? Colors.white
                                                        : const Color(
                                                            0xFF001A51,
                                                          )),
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
                                          color:
                                              controller.selectedTab.value == 1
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
                                              color:
                                                  controller
                                                          .selectedTab
                                                          .value ==
                                                      1
                                                  ? Colors.white
                                                  : (isDark
                                                        ? Colors.white
                                                        : const Color(
                                                            0xFF001A51,
                                                          )),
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
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Content based on selected tab
                          Obx(() {
                            final data = controller.myProfile.value?.data;
                            final profile = data?.professionalProfile;
                            if (controller.selectedTab.value == 0) {
                              // Basic Info Tab
                              return Column(
                                children: [
                                  _buildProfileField(
                                    'Name',
                                    data?.name ?? 'No Name',
                                    apiKey: ApiFields.name,
                                  ),
                                  _buildProfileField(
                                    'Expertise',
                                    profile?.specialization?.join(', ') ??
                                        'No Specialization',
                                    apiKey: ApiFields.specialization,
                                  ),
                                  _buildProfileField(
                                    'Contact number',
                                    data?.phone ?? 'No Phone',
                                    apiKey: ApiFields.phone,
                                  ),
                                  _buildProfileField(
                                    'Email',
                                    data?.email ?? 'No Email',
                                    apiKey: ApiFields.email,
                                  ),
                                  _buildProfileField(
                                    'House address',
                                    data?.location?.address ?? 'No Address',
                                    apiKey: ApiFields.address,
                                  ),
                                  _buildProfileField(
                                    'Gender',
                                    data?.gender ?? 'No Gender',
                                    apiKey: ApiFields.gender,
                                  ),
                                  _buildProfileField(
                                    'Bio',
                                    profile?.bio ?? 'No Bio',
                                    apiKey: ApiFields.bio,
                                  ),
                                  _buildServiceLocationsField(),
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
              // Loading Overlay
              if (controller.isLoading.value)
                Container(
                  color: Colors.black.withValues(alpha: 0.3),
                  child: const Center(child: CircularProgressIndicator()),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileField(String label, String value, {String? apiKey}) {
    return Builder(
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1F3265) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isDark
                ? []
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
            border: isDark ? null : Border.all(color: const Color(0xFFE2E2E3)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.6)
                            : const Color(0xFF717182),
                        fontSize: 13,
                        fontFamily: 'Urbanist',
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.50,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      value,
                      style: TextStyle(
                        color: isDark ? Colors.white : const Color(0xFF001A51),
                        fontSize: 16,
                        fontFamily: 'Urbanist',
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.50,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (apiKey == ApiFields.name ||
                  apiKey == ApiFields.phone ||
                  apiKey == ApiFields.address)
                GestureDetector(
                  onTap: () {
                    if (apiKey != null) {
                      _showEditDialog(label, value, apiKey);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.1)
                          : const Color(0xFFF0F2F5),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.edit_rounded,
                      color: isDark
                          ? const Color(0xFFCCA76A)
                          : const Color(0xFF001A51),
                      size: 20,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  void _showEditDialog(String label, String currentValue, String apiKey) {
    final TextEditingController textController = TextEditingController(
      text: currentValue,
    );
    final isDark = Theme.of(Get.context!).brightness == Brightness.dark;

    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: 337,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1F3265) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Edit $label',
                style: TextStyle(
                  color: isDark ? Colors.white : const Color(0xFF001A51),
                  fontSize: 18,
                  fontFamily: 'Urbanist',
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.black.withValues(alpha: 0.2)
                      : const Color(0xFFF0F2F5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDark
                        ? const Color(0xFFCCA76A).withValues(alpha: 0.3)
                        : const Color(0xFFE2E2E3),
                  ),
                ),
                child: TextField(
                  controller: textController,
                  maxLines:
                      apiKey == ApiFields.bio || apiKey == ApiFields.address
                      ? 3
                      : 1,
                  style: TextStyle(
                    color: isDark ? Colors.white : const Color(0xFF001A51),
                    fontSize: 15,
                    fontFamily: 'Urbanist',
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          color: isDark
                              ? Colors.white70
                              : const Color(0xFF717182),
                          fontSize: 16,
                          fontFamily: 'Urbanist',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        Get.back();
                        Map<String, dynamic> body = {};
                        if (apiKey == ApiFields.address) {
                          body = {
                            ApiFields.location: {
                              ApiFields.address: textController.text.trim(),
                            },
                          };
                        } else if (apiKey == ApiFields.specialization) {
                          body = {
                            apiKey: textController.text
                                .split(',')
                                .map((e) => e.trim())
                                .where((e) => e.isNotEmpty)
                                .toList(),
                          };
                        } else {
                          body = {apiKey: textController.text.trim()};
                        }
                        await controller.updateProfile(body);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFCCA76A),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text(
                        'Save Changes',
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'Urbanist',
                          fontWeight: FontWeight.w700,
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
                color: isDark
                    ? const Color(0xFF1F3265)
                    : const Color(0xFFE2E2E3),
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
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF001A51),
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
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF001A51),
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
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPortfolioContent() {
    final data = controller.myProfile.value?.data;
    final profile = data?.professionalProfile;
    final List<String> portfolioImages =
        profile?.media
            ?.map((m) => m.mediaUrl ?? '')
            .where((url) => url.isNotEmpty)
            .toList() ??
        [];

    return Column(
      children: [
        // Add New Photo Button
        GestureDetector(
          onTap: () {
            controller.pickPortfolioImage();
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
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.transparent : Colors.white,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.add, color: Color(0xFFCCA76A), size: 24),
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
            },
          ),
        ),
        const SizedBox(height: 16),

        // Portfolio Grid
        portfolioImages.isEmpty
            ? const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Text(
                  'No portfolio photos uploaded yet.',
                  style: TextStyle(color: Colors.grey),
                ),
              )
            : GridView.builder(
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
        return GestureDetector(
          onTap: () => _showImagePreview(context, imagePath),
          child: Container(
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
                  imagePath.startsWith('http')
                      ? Image.network(
                          imagePath,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.broken_image),
                        )
                      : Image.asset(imagePath, fit: BoxFit.cover),

                  // Delete Icon
                  // Positioned(
                  //   top: 8,
                  //   right: 8,
                  //   child: GestureDetector(
                  //     onTap: () {
                  //       // Delete logic
                  //       Get.snackbar('Delete', 'Delete photo functionality');
                  //     },
                  //     child: Container(
                  //       padding: const EdgeInsets.all(4),
                  //       decoration: BoxDecoration(
                  //         color: Colors.black.withOpacity(0.5),
                  //         borderRadius: BorderRadius.circular(20),
                  //       ),
                  //       child: const Icon(
                  //         Icons.delete_outline_rounded,
                  //         color: Colors.white,
                  //         size: 20,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showImagePreview(BuildContext context, String imagePath) {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Stack(
          alignment: Alignment.center,
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                color: Colors.black.withValues(alpha: 0.9),
                width: double.infinity,
                height: double.infinity,
              ),
            ),
            InteractiveViewer(
              panEnabled: true,
              boundaryMargin: const EdgeInsets.all(20),
              minScale: 0.5,
              maxScale: 4,
              child: imagePath.startsWith('http')
                  ? Image.network(
                      imagePath,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image, color: Colors.white, size: 50),
                    )
                  : Image.asset(imagePath, fit: BoxFit.contain),
            ),
            Positioned(
              top: MediaQuery.of(context).padding.top + 16,
              right: 16,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 30),
                onPressed: () => Get.back(),
              ),
            ),
          ],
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
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          Radius.circular(borderRadius),
        ),
      );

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
