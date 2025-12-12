import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';

class ExpandableHeaderWidget extends StatelessWidget {
  final String title;
  final bool expanded;
  final bool isDark;
  final VoidCallback onTap;

  const ExpandableHeaderWidget({
    super.key,
    required this.title,
    required this.expanded,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48.h,
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isDark ? AppColors.black161616 : Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isDark ? AppColors.grey232323 : AppColors.greyEAEAEA,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            customText(
              text: title,
              fontSize: 16.sp,
              color: isDark ? Colors.white : AppColors.black111111,
            ),
            Icon(
              expanded
                  ? Icons.keyboard_arrow_up_rounded
                  : Icons.keyboard_arrow_down_rounded,
              color: isDark ? Colors.white70 : AppColors.grey666666,
              size: 28.sp,
            ),
          ],
        ),
      ),
    );
  }
}
