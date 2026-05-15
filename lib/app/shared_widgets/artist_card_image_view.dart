import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/core/constants/app_colors.dart';
import '../../core/constants/app_images.dart';
import '../../core/utils/utils.dart';

class ArtistCardImageView extends StatelessWidget {
  final Widget? backButton;
  final Widget? infoWidget;
  final double? height;
  final Color? gradientColor1;
  final Color? gradientColor2;
  final VoidCallback? onTapFavourite;
  final String? imageUrl;
  final bool isFavourite;

  const ArtistCardImageView({
    super.key,
    this.backButton,
    this.infoWidget,
    this.height,
    this.gradientColor1,
    this.gradientColor2,
    this.onTapFavourite,
    this.imageUrl,
    this.isFavourite = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height ?? 200.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8.w),
          topRight: Radius.circular(8.w),
        ),
        image: DecorationImage(
          image:
              (imageUrl != null &&
                  imageUrl!.isNotEmpty &&
                  (imageUrl!.startsWith('http') ||
                      imageUrl!.startsWith('https')))
              ? NetworkImage(imageUrl!) as ImageProvider
              : const AssetImage(AppImages.makeupArtist),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        alignment: Alignment.topRight,
        padding: EdgeInsets.only(right: 12.w, top: 12.h, left: 12.w),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentGeometry.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              gradientColor1 ?? Colors.transparent,
              gradientColor2 ?? Colors.black.withAlpha(150),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 10.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  backButton ?? SizedBox.shrink(),
                  Utils.gradientCircularIcon(
                    icon: Icons.favorite,
                    onTap: onTapFavourite,
                    iconColor: isFavourite ? AppColors.appRed : Colors.white,
                    themeContext: context,
                  ),
                ],
              ),
            ),
            infoWidget ?? SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
