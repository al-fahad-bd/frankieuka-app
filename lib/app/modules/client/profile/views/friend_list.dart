import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:frankieuka/app/shared_widgets/user_card.dart';
import 'package:frankieuka/core/constants/app_colors.dart';

class FriendList extends StatelessWidget {
  const FriendList({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundColor : AppColors.lightBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back,
              color: isDark ? Colors.white : const Color(0xFF001F54)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Favorite List',
          style: TextStyle(
            color: isDark ? Colors.white : const Color(0xFF001F54),
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: List.generate(
              6,
              (index) => UserCard(
                name: 'Savannah Nguyen',
                avatarUrl: 'assets/images/profile.png',
                profession: 'Barber',
                rating: 4.8,
                isVerified: true,
                onLikePressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Added to favorites!')),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
