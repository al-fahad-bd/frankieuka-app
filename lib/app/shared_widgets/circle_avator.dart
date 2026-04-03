import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CircleAvator extends StatelessWidget {
  final String? imageUrl;
  final File? imageFile;
  final bool isAsset;
  final double size;
  final Color borderColor;
  final double borderWidth;
  final double innerPadding;

  const CircleAvator({
    super.key,
    this.imageUrl,
    this.imageFile,
    this.isAsset = false,
    this.size = 110,
    this.borderColor = const Color(0xFFD4AF6A),
    this.borderWidth = 4,
    this.innerPadding = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.w,
      height: size.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: borderColor,
          width: borderWidth,
        ),
      ),
      padding: EdgeInsets.all(innerPadding),
      child: ClipOval(
        child: Container(
          color: Colors.grey[300],
          child: _buildImage(),
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (imageFile != null) {
      return Image.file(
        imageFile!,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _defaultIcon(),
      );
    }

    if (imageUrl == null || imageUrl!.isEmpty) {
      return _defaultIcon();
    }

    if (isAsset) {
      return Image.asset(
        imageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _defaultIcon(),
      );
    }

    return Image.network(
      imageUrl!,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _defaultIcon(),
    );
  }

  Widget _defaultIcon() {
    return Center(
      child: Icon(Icons.person, size: size * 0.5, color: Colors.grey),
    );
  }
}
