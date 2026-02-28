import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_icons.dart';
import 'package:hexagon/hexagon.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_images.dart';

class HexagonAvatar extends StatelessWidget {
  const HexagonAvatar({
    super.key, this.imageFile,
  });

  final File? imageFile;

  @override
  Widget build(BuildContext context) {
    return HexagonWidget.flat(
      width: 110.w,
      color: AppColors.primaryColor,
      padding: 3.r,
      cornerRadius: 16.r,
      child: HexagonWidget.flat(
        width: 100.w,
        height: 100.h,
        cornerRadius: 16.r,
        color: AppColors.backgroundColor,
        child: HexagonWidget.flat(
          width: 90.w,
          height: 90.h,
          color: AppColors.surfaceColor,
          cornerRadius: 14.r,
          child: imageFile != null ? Image.file(imageFile!,fit: BoxFit.cover,height: 90.h,) : Icon(Icons.person,color: AppColors.white,size: 36.r,),
        ),
      ),
    );
  }
}