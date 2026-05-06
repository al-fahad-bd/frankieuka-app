import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/my_reviews_controller.dart';
import 'widgets/my_review_tile.dart';

class MyReviewsView extends GetView<MyReviewsController> {
  const MyReviewsView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF000C2B)
          : const Color(0xFFFBFBFB),
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF000C2B) : Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: isDark ? Colors.white : const Color(0xFF001A51),
            size: 20,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'My Reviews',
          style: TextStyle(
            color: isDark ? Colors.white : const Color(0xFF001A51),
            fontSize: 20.sp,
            fontFamily: 'Urbanist',
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFFFD6C57),
              ),
            );
          }

          if (controller.errorMessage.value.isNotEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Text(
                  controller.errorMessage.value,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontSize: 16.sp,
                    fontFamily: 'Urbanist',
                  ),
                ),
              ),
            );
          }

          if (controller.reviews.isEmpty) {
            return Center(
              child: Text(
                'No reviews yet',
                style: TextStyle(
                  color: isDark ? Colors.white70 : const Color(0xFF717182),
                  fontSize: 16.sp,
                  fontFamily: 'Urbanist',
                ),
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            itemCount: controller.reviews.length,
            itemBuilder: (context, index) {
              final review = controller.reviews[index];
              return MyReviewTile(review: review);
            },
          );
        }),
      ),
    );
  }
}
