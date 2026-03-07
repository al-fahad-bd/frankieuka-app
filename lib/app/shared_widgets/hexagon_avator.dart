import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HexagonAvatar extends StatelessWidget {
  final String imageUrl;
  final bool isAsset;
  final bool isFile;
  final double size;
  final Color borderColor;
  final double borderWidth;
  final double radius;
  final double innerPadding;

  const HexagonAvatar({
    super.key,
    required this.imageUrl,
    this.isAsset = false,
    this.isFile = false,
    this.size = 110,
    this.borderColor = const Color(0xFFD4AF6A),
    this.borderWidth = 4,
    this.radius = 12,
    this.innerPadding = 8,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.w,
      height: size.w,
      child: Stack(
        children: [
          CustomPaint(
            size: Size(size.w, size.w),
            painter: _HexagonBorderPainter(borderColor, borderWidth, radius),
          ),

          Padding(
            padding: EdgeInsets.all(innerPadding),
            child: ClipPath(
              clipper: _RoundedHexagonClipper(radius * 0.6),
              child: Container(
                color: Colors.grey[300],
                child: imageUrl.isEmpty
                    ? _defaultIcon()
                    : isFile
                    ? Image.file(
                        File(imageUrl),
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _defaultIcon(),
                      )
                    : isAsset
                    ? Image.asset(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _defaultIcon(),
                      )
                    : Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _defaultIcon(),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _defaultIcon() {
    return Center(
      child: Icon(Icons.person, size: size * 0.5, color: Colors.grey),
    );
  }
}

Path _roundedRegularHexagon(Size size, double radius) {
  final w = size.width;
  final h = size.height;
  final cx = w / 2;
  final cy = h / 2;

  final R = w * 0.48;

  final path = Path();
  final points = <Offset>[];

  for (int i = 0; i < 6; i++) {
    final angle = (pi / 3) * i;
    points.add(Offset(cx + R * cos(angle), cy + R * sin(angle)));
  }

  for (int i = 0; i < 6; i++) {
    final p1 = points[i];
    final p2 = points[(i + 1) % 6];

    final direction = (p2 - p1).direction;
    final offset = Offset(radius * cos(direction), radius * sin(direction));

    if (i == 0) {
      path.moveTo(p1.dx + offset.dx, p1.dy + offset.dy);
    } else {
      path.lineTo(p1.dx + offset.dx, p1.dy + offset.dy);
    }

    final nextDirection = (points[(i + 2) % 6] - p2).direction;
    final arcOffset = Offset(
      radius * cos(nextDirection),
      radius * sin(nextDirection),
    );

    path.quadraticBezierTo(
      p2.dx,
      p2.dy,
      p2.dx + arcOffset.dx,
      p2.dy + arcOffset.dy,
    );
  }

  path.close();
  return path;
}

class _RoundedHexagonClipper extends CustomClipper<Path> {
  final double radius;
  _RoundedHexagonClipper(this.radius);

  @override
  Path getClip(Size size) => _roundedRegularHexagon(size, radius);

  @override
  bool shouldReclip(_) => false;
}

class _HexagonBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double radius;

  _HexagonBorderPainter(this.color, this.strokeWidth, this.radius);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..isAntiAlias = true;

    final path = _roundedRegularHexagon(size, radius);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}
