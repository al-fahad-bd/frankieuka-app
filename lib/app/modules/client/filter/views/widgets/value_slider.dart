import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constants/app_colors.dart';

class ValueSlider extends StatelessWidget {
  final double min;
  final double max;
  final Color activeColor;
  final Color inactiveColor;
  final String? title;
  final String? titleValue;
  final ValueChanged? onChanged;
  final double currentValue;

  const ValueSlider({
    super.key,
    this.min = 1,
    this.max = 100,
    this.activeColor = AppColors.primaryColor,
    this.inactiveColor = AppColors.surfaceColor,
    this.title,
    this.titleValue,
    this.onChanged,
    required this.currentValue,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title ?? '',
              style: textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w700,
                fontFamily: 'Urbanist',
                color: isDark ? AppColors.white : Colors.black,
              ),
            ),
            Text(
              titleValue ?? '',
              style: textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                fontFamily: 'Urbanist',
                color: isDark ? AppColors.white : Colors.grey[600],
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 6.h,
            thumbShape: RoundSliderThumbShape(enabledThumbRadius: 10.r),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 0),
            activeTrackColor: activeColor,
            inactiveTrackColor: isDark
                ? AppColors.surfaceColor
                : Colors.grey[300],
            thumbColor: activeColor,
            overlayColor: activeColor.withAlpha(52),
            padding: EdgeInsets.zero,
          ),
          child: Slider(
            value: currentValue,
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

// class _BorderedThumbShape extends SliderComponentShape {
//   final double thumbRadius;
//   final Color borderColor;
//   final double borderWidth;
//   final Color fillColor;

//   const _BorderedThumbShape({
//     required this.thumbRadius,
//     required this.borderColor,
//     required this.borderWidth,
//     required this.fillColor,
//   });

//   @override
//   Size getPreferredSize(bool isEnabled, bool isDiscrete) {
//     return Size.fromRadius(thumbRadius + borderWidth);
//   }

//   @override
//   void paint(
//     PaintingContext context,
//     Offset center, {
//     required Animation<double> activationAnimation,
//     required Animation<double> enableAnimation,
//     required bool isDiscrete,
//     required TextPainter labelPainter,
//     required RenderBox parentBox,
//     required SliderThemeData sliderTheme,
//     required TextDirection textDirection,
//     required double value,
//     required double textScaleFactor,
//     required Size sizeWithOverflow,
//   }) {
//     final canvas = context.canvas;

//     // Draw border
//     final borderPaint = Paint()
//       ..color = borderColor
//       ..style = PaintingStyle.fill;
//     canvas.drawCircle(center, thumbRadius + borderWidth, borderPaint);

//     // Draw fill
//     final fillPaint = Paint()
//       ..color = fillColor
//       ..style = PaintingStyle.fill;
//     canvas.drawCircle(center, thumbRadius, fillPaint);
//   }
// }
