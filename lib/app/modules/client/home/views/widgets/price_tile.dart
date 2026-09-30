import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavishly/core/constants/app_colors.dart';

class PriceTile extends StatelessWidget {
  final String? price;
  final String? currency;

  const PriceTile({super.key, this.price, this.currency});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    num? parsedNum = price != null ? num.tryParse(price!) : null;
    final formattedPrice = (parsedNum != null)
        ? ((parsedNum % 1 == 0) ? parsedNum.toInt().toString() : parsedNum.toStringAsFixed(2))
        : (price ?? "0");

    return CustomPaint(
      painter: CornerBorderPainter(
        color: isDark ? Colors.white : const Color(0xFF001A51),
        strokeWidth: 1.5,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: isDark ? AppColors.backgroundColor : const Color(0xFFF8F6F9),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "From",
              style: TextStyle(
                color: isDark ? Colors.white70 : const Color(0xFF717182),
                fontSize: 8.sp,
                fontFamily: 'Urbanist',
              ),
            ),
            Text(
              "Total $formattedPrice",
              style: TextStyle(
                color: isDark ? Colors.white : const Color(0xFF001A51),
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                fontFamily: 'Urbanist',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CornerBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;

  CornerBorderPainter({required this.color, this.strokeWidth = 2});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    const corner = 12.0;

    // Top-left corner
    canvas.drawLine(const Offset(0, 0), Offset(corner, 0), paint);
    canvas.drawLine(const Offset(0, 0), Offset(0, corner), paint);

    // Top-right
    canvas.drawLine(
      Offset(size.width, 0),
      Offset(size.width - corner, 0),
      paint,
    );
    canvas.drawLine(const Offset(0, 0), Offset(0, 0), paint);
    canvas.drawLine(Offset(size.width, 0), Offset(size.width, corner), paint);

    // Bottom-left
    canvas.drawLine(
      Offset(0, size.height),
      Offset(0, size.height - corner),
      paint,
    );
    canvas.drawLine(Offset(0, size.height), Offset(corner, size.height), paint);

    // Bottom-right
    canvas.drawLine(
      Offset(size.width, size.height),
      Offset(size.width - corner, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(size.width, size.height),
      Offset(size.width, size.height - corner),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
