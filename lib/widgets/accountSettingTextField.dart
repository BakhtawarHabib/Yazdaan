import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:svg_flutter/svg.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';

class AccountSettingField extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final bool isDark;
  final String? iconPath; // optional SVG icon
  final bool hasIcon;

  const AccountSettingField({
    super.key,
    required this.label,
    required this.controller,
    required this.hintText,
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
            fontSize: 12.sp,
            color: isDark ? AppColors.grey777777 : AppColors.grey666666,
          ),
          size10h,
          TextFormField(
            controller: controller,
            style: TextStyle(
              color: isDark ? Colors.white : AppColors.black111111,
              fontSize: 14.sp,
            ),
            readOnly: true,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(
                fontFamily: 'Inter',
                color: AppColors.grey777777,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
              prefixIcon:
                  hasIcon
                      ? Padding(
                        padding: EdgeInsets.only(
                          left: 10,
                          right: 5,
                          bottom: 15,
                          top: 15,
                        ),
                        child: SvgPicture.asset(
                          iconPath ?? "",
                          color:
                              isDark
                                  ? AppColors.grey777777
                                  : AppColors.grey666666,
                        ),
                      )
                      : null,
              filled: true,
              fillColor: isDark ? AppColors.black161616 : AppColors.whiteFFFFFF,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 10.w,
                vertical: 10.h,
              ),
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
