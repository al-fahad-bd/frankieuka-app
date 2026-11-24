import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/core/constants/app_colors.dart';
import 'package:lavishly/core/constants/app_icons.dart';

class CustomBottomNavBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool isProfessional;
  final VoidCallback? onCenterTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.isProfessional = false,
    this.onCenterTap,
  });

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int? _pressedIndex;
  bool _isCenterPressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    // Dimensions
    final topOffset = 22.h;
    final barHeight = 65.h;
    final totalHeight = topOffset + barHeight + bottomPadding;

    final barColor = isDark ? const Color(0xFF101B37) : Colors.white;
    final borderColor = isDark ? const Color(0xFF1E2D4F) : const Color(0xFFECEFF2);
    final shadowColor = isDark
        ? Colors.black.withValues(alpha: 0.45)
        : Colors.black.withValues(alpha: 0.08);

    // Client centre button (Book Now) opens a new screen, so it is never a
    // selected tab.
    const isCenterSelected = false;

    return SizedBox(
      height: totalHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 1. Sculpted Notched Background
          Positioned.fill(
            child: CustomPaint(
              painter: NotchedBarPainter(
                color: barColor,
                borderColor: borderColor,
                shadowColor: shadowColor,
                topOffset: topOffset,
                notchRadius: 33.r,
                notchDepth: 32.h,
              ),
            ),
          ),

          // 2. Navigation Items Row
          Positioned(
            left: 0,
            right: 0,
            top: topOffset,
            bottom: bottomPadding,
            child: Row(
              children: [
                // Left 2 items
                Expanded(
                  child: _buildItem(
                    index: 0,
                    icon: AppIcons.home,
                    label: 'Home',
                    targetIndex: 0,
                    isDark: isDark,
                  ),
                ),
                // Client screens: 0 Home, 1 Near By, 2 Booking, 3 Profile.
                // Professional screens: 0 Home, 1 Booking, 2 Earning, 3 Settings.
                Expanded(
                  child: _buildItem(
                    index: 1,
                    icon: AppIcons.booking,
                    label: 'Booking',
                    targetIndex: widget.isProfessional ? 1 : 2,
                    isDark: isDark,
                  ),
                ),

                // Center cradle gap (client: "Book Now" label under the button)
                SizedBox(
                  width: 76.w,
                  child: widget.isProfessional
                      ? null
                      : Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 8.h),
                            child: Text(
                              'Book Now',
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: 10.5.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryColor,
                                letterSpacing: 0.1,
                              ),
                            ),
                          ),
                        ),
                ),

                // Right 2 items
                Expanded(
                  child: _buildItem(
                    index: 2,
                    icon: widget.isProfessional
                        ? AppIcons.earning
                        : AppIcons.nearBy,
                    label: widget.isProfessional ? 'Earning' : 'Near By',
                    targetIndex: widget.isProfessional ? 2 : 1,
                    isDark: isDark,
                  ),
                ),
                Expanded(
                  child: _buildItem(
                    index: 3,
                    icon: widget.isProfessional
                        ? AppIcons.setting
                        : AppIcons.profile,
                    label: widget.isProfessional ? 'Settings' : 'Profile',
                    targetIndex: 3,
                    isDark: isDark,
                  ),
                ),
              ],
            ),
          ),

          // 3. Elevated Center Floating Action Button
          Positioned(
            top: 2.h,
            left: 0,
            right: 0,
            child: Center(
              child: _buildCenterButton(
                isCenterSelected: isCenterSelected,
                isDark: isDark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItem({
    required int index,
    required String icon,
    required String label,
    required int targetIndex,
    required bool isDark,
  }) {
    final isSelected = widget.currentIndex == targetIndex;
    final isPressed = _pressedIndex == index;

    final unselectedColor = isDark
        ? const Color(0xFF8A98B2)
        : const Color(0xFF7A869A);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressedIndex = index),
      onTapUp: (_) => setState(() => _pressedIndex = null),
      onTapCancel: () => setState(() => _pressedIndex = null),
      onTap: () {
        HapticFeedback.lightImpact();
        widget.onTap(targetIndex);
      },
      child: AnimatedScale(
        scale: isPressed ? 0.92 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon with subtle glow when selected
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.all(4.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? AppColors.primaryColor.withValues(alpha: 0.12)
                    : Colors.transparent,
              ),
              child: Image.asset(
                icon,
                width: 22.r,
                height: 22.r,
                color: isSelected ? AppColors.primaryColor : unselectedColor,
              ),
            ),
            SizedBox(height: 2.h),

            // Label
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10.5.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? AppColors.primaryColor : unselectedColor,
                letterSpacing: 0.1,
              ),
            ),

            SizedBox(height: 3.h),

            // Active indicator pill
            SizedBox(
              height: 2.5.h,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                width: isSelected ? 14.w : 0,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCenterButton({
    required bool isCenterSelected,
    required bool isDark,
  }) {
    final iconAsset =
        widget.isProfessional ? AppIcons.professional : AppIcons.booking;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _isCenterPressed = true),
      onTapUp: (_) => setState(() => _isCenterPressed = false),
      onTapCancel: () => setState(() => _isCenterPressed = false),
      onTap: () {
        HapticFeedback.mediumImpact();
        if (widget.onCenterTap != null) {
          widget.onCenterTap!();
        } else {
          widget.onTap(2);
        }
      },
      child: AnimatedScale(
        scale: _isCenterPressed ? 0.92 : (isCenterSelected ? 1.04 : 1.0),
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOutCubic,
        child: Container(
          width: 56.r,
          height: 56.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFE2C48E), // Light champagne highlight
                Color(0xFFCCA76A), // Primary gold
                Color(0xFFB38947), // Deep rich gold
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFCCA76A).withValues(
                  alpha: isCenterSelected ? 0.55 : 0.38,
                ),
                blurRadius: isCenterSelected ? 18 : 12,
                offset: const Offset(0, 6),
                spreadRadius: isCenterSelected ? 2 : 0,
              ),
            ],
            border: Border.all(
              color: isDark ? const Color(0xFF101B37) : Colors.white,
              width: 3.5.r,
            ),
          ),
          child: Center(
            child: Image.asset(
              iconAsset,
              width: 26.r,
              height: 26.r,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class NotchedBarPainter extends CustomPainter {
  final Color color;
  final Color borderColor;
  final Color shadowColor;
  final double topOffset;
  final double notchRadius;
  final double notchDepth;

  NotchedBarPainter({
    required this.color,
    required this.borderColor,
    required this.shadowColor,
    required this.topOffset,
    required this.notchRadius,
    required this.notchDepth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final y0 = topOffset;
    final r = notchRadius;
    final d = notchDepth;

    final path = Path();

    // Top-left corner
    path.moveTo(0, y0 + 16.r);
    path.quadraticBezierTo(0, y0, 16.r, y0);

    // Flat line towards center notch
    final notchStartX = cx - r - 12.w;
    path.lineTo(notchStartX, y0);

    // Smooth cubic bezier easing down into cradle
    path.cubicTo(
      cx - r + 4.w,
      y0,
      cx - r + 2.w,
      y0 + d,
      cx,
      y0 + d,
    );

    // Smooth cubic bezier easing up out of cradle
    path.cubicTo(
      cx + r - 2.w,
      y0 + d,
      cx + r - 4.w,
      y0,
      cx + r + 12.w,
      y0,
    );

    // Flat line towards top-right corner
    path.lineTo(w - 16.r, y0);
    path.quadraticBezierTo(w, y0, w, y0 + 16.r);

    // Down to bottom-right, bottom-left, close
    path.lineTo(w, h);
    path.lineTo(0, h);
    path.close();

    // 1. Draw ambient shadow
    canvas.drawShadow(path, shadowColor, 6.0, true);

    // 2. Draw background fill
    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, fillPaint);

    // 3. Draw subtle top contour border
    final borderPath = Path();
    borderPath.moveTo(0, y0 + 16.r);
    borderPath.quadraticBezierTo(0, y0, 16.r, y0);
    borderPath.lineTo(notchStartX, y0);
    borderPath.cubicTo(
      cx - r + 4.w,
      y0,
      cx - r + 2.w,
      y0 + d,
      cx,
      y0 + d,
    );
    borderPath.cubicTo(
      cx + r - 2.w,
      y0 + d,
      cx + r - 4.w,
      y0,
      cx + r + 12.w,
      y0,
    );
    borderPath.lineTo(w - 16.r, y0);
    borderPath.quadraticBezierTo(w, y0, w, y0 + 16.r);

    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    canvas.drawPath(borderPath, borderPaint);
  }

  @override
  bool shouldRepaint(covariant NotchedBarPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.borderColor != borderColor ||
        oldDelegate.shadowColor != shadowColor ||
        oldDelegate.topOffset != topOffset ||
        oldDelegate.notchRadius != notchRadius ||
        oldDelegate.notchDepth != notchDepth;
  }
}
