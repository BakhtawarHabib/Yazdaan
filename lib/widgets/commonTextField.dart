import 'package:flutter/material.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/app_styles.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? Function(String?)? validator;

  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextFormField(
      controller: controller,
      validator: validator,
      style: TextStyle(color: isDark ? Colors.white : Colors.black),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          color: isDark ? AppColors.grey909090 : AppColors.grey707070,
        ),
        filled: true,
        fillColor: isDark ? AppColors.black18171A : AppColors.whiteF1F2EC,
        border: AppStyles.textFieldOutlineBorder(context),
        enabledBorder: AppStyles.textFieldOutlineBorder(context),
      ),
    );
  }
}
