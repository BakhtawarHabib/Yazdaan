import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:svg_flutter/svg.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';

class CustomTextFieldWidget extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool isDark;
  final String? iconPath; // optional SVG icon
  final bool hasIcon;

  const CustomTextFieldWidget({
    super.key,
    required this.label,
    required this.controller,
    required this.isDark,
    this.iconPath,
    this.hasIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          customText(
            text: "$label:",
            fontSize: 13.sp,
            color: isDark ? AppColors.grey777777 : AppColors.grey666666,
          ),
          SizedBox(height: hasIcon ? 6.h : 10.h),
          TextFormField(
            controller: controller,
            style: TextStyle(
              color: isDark ? Colors.white : AppColors.black111111,
              fontSize: 14.sp,
            ),
            decoration: InputDecoration(
              prefixIcon: hasIcon
                  ? Padding(
                      padding: EdgeInsets.all(12.0),
                      child: SvgPicture.asset(
                        iconPath ?? "",
                        color: isDark
                            ? AppColors.whiteFFFFFF
                            : AppColors.black111111,
                      ),
                    )
                  : null,
              filled: true,
              fillColor:
                  isDark ? AppColors.black161616 : AppColors.whiteFAFAFA,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(
                  color: isDark ? AppColors.grey232323 : AppColors.greyEAEAEA,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(
                  color: isDark ? AppColors.grey232323 : AppColors.greyEAEAEA,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(
                  color: isDark ? AppColors.grey232323 : AppColors.greyEAEAEA,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
