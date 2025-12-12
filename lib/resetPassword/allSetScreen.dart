import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:svg_flutter/svg.dart';
import 'package:yazdaan/constants/app_colors.dart';

import 'package:yazdaan/theme/theme_controller.dart';
import 'package:yazdaan/widgets/common_button_widget.dart';
import 'package:yazdaan/constants/text_helper.dart';
import 'package:yazdaan/config/utils.dart';

class AllSetScreen extends StatefulWidget {
  const AllSetScreen({Key? key}) : super(key: key);

  @override
  State<AllSetScreen> createState() => _AllSetScreenState();
}

class _AllSetScreenState extends State<AllSetScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GetBuilder<ThemeController>(
      builder: (themeController) {
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    size30h,

                    /// Dark Mode Toggle
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        padding: EdgeInsets.all(10),
                        width: 170.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          color:
                              isDark
                                  ? AppColors.black161616
                                  : AppColors.whiteFFFFFF,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SvgPicture.asset(
                              "assets/icons/moon_icon.svg",
                              color:
                                  isDark
                                      ? AppColors.whiteFFFFFF
                                      : AppColors.black000000,
                            ),
                            customText(text: "Dark Mode"),
                            SizedBox(
                              width: 40.w,
                              height: 16.h,
                              child: FittedBox(
                                fit: BoxFit.cover,
                                child: Switch(
                                  value:
                                      themeController.theme == ThemeMode.dark,
                                  onChanged:
                                      (val) => themeController.toggleTheme(),
                                  activeColor: AppColors.primaryColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    size100h,

                    Center(
                      child: Container(
                        width: 100.w,
                        height: 80.w,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color:
                                isDark
                                    ? AppColors.grey232323
                                    : AppColors.greyEAEAEA,
                          ),
                          color:
                              isDark
                                  ? AppColors.black161616
                                  : AppColors.whiteFFFFFF,
                          borderRadius: BorderRadius.circular(24.r),
                        ),
                        child: SvgPicture.asset("assets/icons/reset_icon.svg"),
                      ),
                    ),

                    size40h,

                    Center(
                      child: customText(
                        text: "All Set",
                        fontSize: 26.sp,
                        fontWeight: FontWeight.w600,
                        color:
                            isDark
                                ? AppColors.whiteFFFFFF
                                : AppColors.black111111,
                      ),
                    ),

                    size10h,

                    /// Subtitle
                    Center(
                      child: customText(
                        text:
                            "Your Password has been reset successfully. You can now sign in with your new password.",
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w400,
                        color:
                            isDark
                                ? AppColors.grey777777
                                : AppColors.grey666666,
                        textAlign: TextAlign.center,
                      ),
                    ),

                    size30h,

                    /// Reset Password Button
                    CommonButtonWidget(
                      title: 'Sign In',
                      onTap: () {},

                      textColor: Colors.white,
                    ),

                    size20h,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
