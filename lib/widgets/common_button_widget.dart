import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';

class CommonButtonWidget extends StatefulWidget {
  final String title;
  final Function()? onTap;
  final double? fontSize;
  final double? borderRadius;
  final double? height;
  final FontWeight? fontWeight;
  final Color? backGroundColor;
  final Color? textColor;
  final Color? borderColor;

  const CommonButtonWidget({
    super.key,
    required this.title,
    this.onTap,
    this.fontSize,
    this.height,
    this.fontWeight,
    this.borderRadius,
    this.backGroundColor,
    this.textColor,
    this.borderColor,
  });

  @override
  State<CommonButtonWidget> createState() => _CommonButtonWidgetState();
}

class _CommonButtonWidgetState extends State<CommonButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        height: widget.height ?? 50.h,

        decoration: BoxDecoration(
          color:
              widget.onTap == null
                  ? Theme.of(context).brightness == Brightness.dark
                      ? AppColors.grey3C3C3C
                      : AppColors.greyF6F6F6
                  : widget.backGroundColor ?? AppColors.primaryColor,
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 16.sp),
          border: Border.all(color: widget.borderColor ?? Colors.transparent),
        ),
        alignment: Alignment.center,
        child: customText(
          text: widget.title,
          fontWeight: widget.fontWeight ?? FontWeight.w500,
          fontSize: widget.fontSize ?? 16.sp,
          color:
              widget.onTap == null
                  ? Theme.of(context).brightness == Brightness.dark
                      ? AppColors.grey777777
                      : AppColors.grey666666
                  : widget.textColor ?? AppColors.whiteFFFFFF,
        ),
      ),
    );
  }
}
