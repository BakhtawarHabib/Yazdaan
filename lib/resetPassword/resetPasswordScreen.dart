import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:svg_flutter/svg.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/app_styles.dart';
import 'package:yazdaan/login/login_controller.dart';
import 'package:yazdaan/resetPassword/allSetScreen.dart';
import 'package:yazdaan/theme/theme_controller.dart';
import 'package:yazdaan/widgets/common_button_widget.dart';
import 'package:yazdaan/constants/text_helper.dart';
import 'package:yazdaan/config/utils.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final LoginController loginCtr = Get.put(LoginController());
  final formKey = GlobalKey<FormState>();
  bool _passwordFocused = false;
  bool _confirmPasswordFocused = false;
  bool _isPasswordFilled = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  void _checkPasswordFilled() {
    setState(() {
      _isPasswordFilled =
          loginCtr.passwordController.text.isNotEmpty &&
          loginCtr.confirmPasswordController.text.isNotEmpty;
    });
  }

  @override
  void initState() {
    super.initState();
    loginCtr.passwordController.addListener(_checkPasswordFilled);
    loginCtr.confirmPasswordController.addListener(_checkPasswordFilled);
  }

  @override
  void dispose() {
    loginCtr.passwordController.removeListener(_checkPasswordFilled);
    loginCtr.confirmPasswordController.removeListener(_checkPasswordFilled);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GetBuilder<ThemeController>(
      builder: (themeController) {
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Form(
                key: formKey,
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

                      size70h,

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
                          child: SvgPicture.asset(
                            "assets/icons/reset_icon.svg",
                          ),
                        ),
                      ),

                      size40h,

                      /// Title
                      Center(
                        child: customText(
                          text: "Reset Password",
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
                              "Enter your new password and confirm it to continue.",
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w400,
                          color:
                              isDark
                                  ? AppColors.grey777777
                                  : AppColors.grey666666,
                          textAlign: TextAlign.center,
                        ),
                      ),

                      size40h,

                      /// Password Field
                      Focus(
                        onFocusChange: (hasFocus) {
                          setState(() => _passwordFocused = hasFocus);
                        },
                        child: TextFormField(
                          obscureText: _obscurePassword,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            if (value.length < 6) {
                              return 'Password must be at least 6 characters';
                            }
                            return null;
                          },
                          controller: loginCtr.passwordController,
                          style: TextStyle(
                            color: isDark ? Colors.white : Colors.black,
                          ),
                          decoration: InputDecoration(
                            suffix: InkWell(
                              onTap: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },

                              child: customText(
                                text: _obscurePassword ? "Show" : "Hide",
                              ),
                            ),

                            hintText: 'Password',
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(14.0),
                              child: SvgPicture.asset(
                                "assets/icons/password_icon.svg",
                                colorFilter: ColorFilter.mode(
                                  _passwordFocused
                                      ? AppColors.primaryColor
                                      : AppColors.grey777777,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),

                            enabledBorder: AppStyles.textFieldOutlineBorder(
                              context,
                            ),
                            focusedBorder: AppStyles.textFieldFocusedBorder(
                              context,
                            ),
                          ),
                        ),
                      ),

                      size20h,

                      /// Confirm Password Field
                      Focus(
                        onFocusChange: (hasFocus) {
                          setState(() => _confirmPasswordFocused = hasFocus);
                        },
                        child: TextFormField(
                          obscureText: _obscureConfirm,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please confirm your password';
                            }
                            if (value != loginCtr.passwordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                          controller: loginCtr.confirmPasswordController,
                          style: TextStyle(
                            color: isDark ? Colors.white : Colors.black,
                          ),
                          decoration: InputDecoration(
                            suffix: InkWell(
                              onTap: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },

                              child: customText(
                                text: _obscurePassword ? "Show" : "Hide",
                              ),
                            ),

                            hintText: 'Confirm Password',
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(14.0),
                              child: SvgPicture.asset(
                                "assets/icons/password_icon.svg",
                                colorFilter: ColorFilter.mode(
                                  _passwordFocused
                                      ? AppColors.primaryColor
                                      : AppColors.grey777777,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),

                            enabledBorder: AppStyles.textFieldOutlineBorder(
                              context,
                            ),
                            focusedBorder: AppStyles.textFieldFocusedBorder(
                              context,
                            ),
                          ),
                        ),
                      ),

                      size30h,

                      /// Reset Password Button
                      CommonButtonWidget(
                        title: 'Update Password',
                        onTap:
                            _isPasswordFilled
                                ? () {
                                  if (formKey.currentState!.validate()) {
                                    Get.to(() => AllSetScreen());
                                  }
                                }
                                : null,
                        textColor:
                            _isPasswordFilled
                                ? Colors.white
                                : AppColors.grey777777,
                      ),

                      size20h,

                      /// Back to Sign in
                      Center(
                        child: InkWell(
                          onTap: () {
                            Get.back();
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.arrow_back,
                                size: 18.sp,
                                color: AppColors.primaryColor,
                              ),
                              size5w,
                              customText(
                                text: "Back to Sign in",
                                fontSize: 15.sp,
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ),
                      ),

                      size50h,
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
