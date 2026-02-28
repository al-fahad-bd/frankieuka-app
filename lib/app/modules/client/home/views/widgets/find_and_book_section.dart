import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../shared_widgets/custom_search_bar.dart';


class FindAndBookSection extends StatelessWidget {
  const FindAndBookSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      width: double.infinity,
      color: isDark ? AppColors.surfaceColor : Colors.white,
      child: Column(
        children: [
          SizedBox(height: 16.h,),
          Text('Find and book best services',style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 32.sp,
              fontFamily: 'Urbanist',
            color: isDark ? AppColors.white : const Color(0xFF001A51),
          ) ,),
          SizedBox(height: 16.h,),
          CustomSearchBar(),
          SizedBox(height: 20.h,)
        ],
      ),
    );
  }
}