import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

class AppStyles {
  static OutlineInputBorder textFieldOutlineBorder(context) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(
          width: 1.5,
          color:
              Theme.of(context).brightness == Brightness.dark
                  ? AppColors.grey232323
                  : AppColors.greyE5E5E5,
        ),
      );
  static OutlineInputBorder textFieldFocusedBorder(context) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(width: 1.5, color: AppColors.primaryColor),
      );

  static Divider divider(context) => Divider(
    color:
        Theme.of(context).brightness == Brightness.dark
            ? AppColors.black2A2A2A
            : AppColors.greyCCCCCC,
  );

  BoxShadow boxShadow = BoxShadow(
    color: AppColors.black000000.withOpacity(0.3),
    spreadRadius: 2,
    blurRadius: 4,
    offset: const Offset(0, 1),
  );

  Radius bR20 = const Radius.circular(20);
  Radius bR00 = const Radius.circular(0);
}
