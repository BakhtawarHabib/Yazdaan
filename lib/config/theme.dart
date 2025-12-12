import 'package:flutter/material.dart';
import 'package:yazdaan/constants/app_colors.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  appBarTheme: AppBarTheme(backgroundColor: AppColors.whiteFAFAFA),
  scaffoldBackgroundColor: AppColors.whiteFAFAFA,
);

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  appBarTheme: AppBarTheme(backgroundColor: AppColors.black111111),
  scaffoldBackgroundColor: AppColors.black111111,
  hintColor: AppColors.grey909090,
);
