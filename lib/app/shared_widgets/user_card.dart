import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserCard extends StatelessWidget {
  final String name;
  final String avatarUrl;
  final String profession;
  final double rating;
  final bool isVerified;
  final VoidCallback? onLikePressed;

  const UserCard({
    super.key,
    required this.name,
    required this.avatarUrl,
    required this.profession,
    required this.rating,
    this.isVerified = false,
    this.onLikePressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: isDark ? null : Colors.white,
        gradient: isDark
            ? const LinearGradient(
                colors: [Color(0xFF1E3A8A), Color(0xFF2E5090)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 90.w,
            height: 90.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              image: DecorationImage(
                image:
                    (avatarUrl.isNotEmpty &&
                        (avatarUrl.startsWith('http') ||
                            avatarUrl.startsWith('https')))
                    ? NetworkImage(avatarUrl) as ImageProvider
                    : const AssetImage('assets/images/broken.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Name with Badge
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF001F54),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 6.w),
                    if (isVerified)
                      Icon(
                        Icons.verified,
                        color: const Color(0xFF00B2AE),
                        size: 18.r,
                      ),
                  ],
                ),
                SizedBox(height: 6.h),
                // Profession
                Row(
                  children: [
                    Icon(
                      Icons.work_outline,
                      color: const Color(0xFF00B2AE),
                      size: 16.r,
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        'Profation : $profession',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: isDark
                              ? Colors.white.withOpacity(0.8)
                              : const Color(0xFF001F54).withOpacity(0.8),
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                // Rating
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      color: const Color(0xFFFCD34D),
                      size: 16.r,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      'Rating : $rating',
                      style: TextStyle(
                        color: isDark
                            ? Colors.white.withOpacity(0.8)
                            : const Color(0xFF001F54).withOpacity(0.8),
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Heart Icon
          GestureDetector(
            onTap: onLikePressed,
            child: Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark ? Colors.white30 : Colors.grey.shade300,
                ),
              ),
              child: Icon(
                Icons.favorite,
                color: const Color(0xFFFF6B9D),
                size: 24.r,
              ),
            ),
          ),
          SizedBox(width: 4.w),
        ],
      ),
    );
  }
}
