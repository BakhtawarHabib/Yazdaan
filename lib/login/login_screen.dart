import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:svg_flutter/svg.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/app_styles.dart';
import 'package:yazdaan/forgotPassword/forgotPasswordScreen.dart';
import 'package:yazdaan/login/login_controller.dart';
import 'package:yazdaan/theme/theme_controller.dart';
import 'package:yazdaan/widgets/common_button_widget.dart';
import 'package:yazdaan/constants/text_helper.dart';
import 'package:yazdaan/config/utils.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LoginController loginCtr = Get.put(LoginController());
  final formKey = GlobalKey<FormState>();

  bool _obscurePassword = true;
  bool _isFormFilled = false;
  bool _emailFocused = false;
  bool _passwordFocused = false;

  void _checkFormFilled() {
    setState(() {
      _isFormFilled =
          loginCtr.uIDController.text.isNotEmpty &&
          loginCtr.passwordController.text.isNotEmpty;
    });
  }

  @override
  void initState() {
    super.initState();
    loginCtr.uIDController.addListener(_checkFormFilled);
    loginCtr.passwordController.addListener(_checkFormFilled);
  }

  @override
  void dispose() {
    loginCtr.uIDController.removeListener(_checkFormFilled);
    loginCtr.passwordController.removeListener(_checkFormFilled);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      builder: (themeController) {
        final isDark = Theme.of(context).brightness == Brightness.dark;

        return Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    SizedBox(
                      height: 430.h,
                      width: Get.width,
                      child: Image.asset(
                        "assets/icons/back_leaf.png",
                        fit: BoxFit.fill,
                      ),
                    ),
                    Positioned(
                      top: 70.h,
                      right: 24.w,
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
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: Offset(0, 2),
                            ),
                          ],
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
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 25, right: 25),
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: customText(
                            text: "Log in",
                            fontSize: 32.sp,
                            fontWeight: FontWeight.w500,
                            color:
                                isDark
                                    ? AppColors.whiteFFFFFF
                                    : AppColors.black111111,
                          ),
                        ),
                        size10h,
                        Center(
                          child: customText(
                            text: "Secure access to your YAZDAAN account.",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color:
                                isDark
                                    ? AppColors.grey777777
                                    : AppColors.grey666666,
                          ),
                        ),
                        size20h,

                        Focus(
                          onFocusChange: (hasFocus) {
                            setState(() => _emailFocused = hasFocus);
                          },
                          child: TextFormField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your UID';
                              }
                              return null;
                            },
                            controller: loginCtr.uIDController,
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
                              hintText: 'UID',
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

                        size20h,

                        Focus(
                          onFocusChange: (hasFocus) {
                            setState(() => _passwordFocused = hasFocus);
                          },
                          child: TextFormField(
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
                            obscureText: _obscurePassword,
                            style: TextStyle(
                              color: isDark ? Colors.white : Colors.black,
                            ),
                            onChanged: (value) {
                              setState(() {});
                            },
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

                        size5h,

                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              Get.to(() => ForgotPasswordScreen());
                            },
                            child: customText(
                              text: "Forgot Password?",
                              fontSize: 14.sp,
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),

                        size20h,

                        CommonButtonWidget(
                          title: 'Get Started',
                          onTap:
                          // _isFormFilled
                          // ?
                          () async {
                            if (formKey.currentState!.validate()) {
                              await loginCtr.uidLoginApi(
                                context,
                                loginCtr.uIDController.text.trim(),
                                loginCtr.passwordController.text.trim(),
                              );
                            }
                          },
                          // : null,
                          textColor:
                              _isFormFilled
                                  ? Colors.white
                                  : AppColors.grey777777,
                        ),
                        // size30h,
                        // PrivacyPolicyTermsWidget(),
                        size24h,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
