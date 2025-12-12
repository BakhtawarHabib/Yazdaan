import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:svg_flutter/svg.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/app_styles.dart';
import 'package:yazdaan/login/login_controller.dart';
import 'package:yazdaan/otpVerification/otpScreen.dart';
import 'package:yazdaan/resetPassword/resetPasswordScreen.dart';
import 'package:yazdaan/theme/theme_controller.dart';
import 'package:yazdaan/widgets/common_button_widget.dart';
import 'package:yazdaan/constants/text_helper.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/widgets/termsPrivacyPolicyWidget.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final LoginController loginCtr = Get.put(LoginController());
  final formKey = GlobalKey<FormState>();
  bool _emailFocused = false;
  bool _isEmailFilled = false;

  void _checkEmailFilled() {
    setState(() {
      _isEmailFilled = loginCtr.emailController.text.isNotEmpty;
    });
  }

  @override
  void initState() {
    super.initState();
    loginCtr.emailController.addListener(_checkEmailFilled);
  }

  @override
  void dispose() {
    loginCtr.emailController.removeListener(_checkEmailFilled);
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
                            "assets/icons/forgotPassword_icon.svg",
                          ),
                        ),
                      ),
                      size40h,
                      Center(
                        child: customText(
                          text: "Forgot Password",
                          fontSize: 26.sp,
                          fontWeight: FontWeight.w600,
                          color:
                              isDark
                                  ? AppColors.whiteFFFFFF
                                  : AppColors.black111111,
                        ),
                      ),
                      size10h,
                      Center(
                        child: customText(
                          text:
                              "We’ll send an OTP to your email to reset your password.",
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
                      Focus(
                        onFocusChange: (hasFocus) {
                          setState(() => _emailFocused = hasFocus);
                        },
                        child: TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email';
                            }
                            return null;
                          },
                          controller: loginCtr.emailController,
                          style: TextStyle(
                            color: isDark ? Colors.white : Colors.black,
                          ),
                          decoration: InputDecoration(
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(14.0),
                              child: SvgPicture.asset(
                                "assets/icons/account_icon.svg",
                                colorFilter: ColorFilter.mode(
                                  _emailFocused
                                      ? AppColors.primaryColor
                                      : AppColors.grey777777,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            hintText: 'Enter your email',
                            border: AppStyles.textFieldOutlineBorder(context),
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
                      CommonButtonWidget(
                        title: 'Send OTP',
                        onTap:
                            _isEmailFilled
                                ? () {
                                  if (formKey.currentState!.validate()) {
                                    Get.to(() => const ResetPasswordScreen());
                                  }
                                }
                                : null,
                        textColor:
                            _isEmailFilled
                                ? Colors.white
                                : AppColors.grey777777,
                      ),
                      size20h,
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
                      PrivacyPolicyTermsWidget(),
                      size24h,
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
