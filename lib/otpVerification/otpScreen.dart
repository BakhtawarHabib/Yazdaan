import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:svg_flutter/svg.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/app_styles.dart';
import 'package:yazdaan/login/login_controller.dart';
import 'package:yazdaan/otpVerification/otpController.dart';
import 'package:yazdaan/theme/theme_controller.dart';
import 'package:yazdaan/widgets/common_button_widget.dart';
import 'package:yazdaan/constants/text_helper.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:yazdaan/widgets/termsPrivacyPolicyWidget.dart';

class OtpVerificationScreen extends StatefulWidget {
  String uid;
  String password;
  OtpVerificationScreen({Key? key, required this.password, required this.uid})
    : super(key: key);

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final OtpController otpCtrl = Get.put(OtpController());
  final formKey = GlobalKey<FormState>();
  String otpCode = "";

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
                          child: SvgPicture.asset("assets/icons/otp_lock.svg"),
                        ),
                      ),
                      size40h,
                      Center(
                        child: customText(
                          text: "OTP Verification",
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
                              "Enter the OTP sent to your phone to verify your login.",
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
                      PinCodeTextField(
                        appContext: context,
                        length: 6,
                        onChanged: (value) {
                          setState(() {
                            otpCode = value;
                          });
                        },
                        obscureText: false,
                        animationType: AnimationType.fade,
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(12.r),
                          fieldHeight: 62.h,
                          fieldWidth: 48.w,
                          inactiveColor:
                              isDark
                                  ? AppColors.grey232323
                                  : AppColors.greyEAEAEA,
                          activeColor: AppColors.primaryColor,
                          selectedColor: AppColors.primaryColor,
                        ),
                        textStyle: TextStyle(fontWeight: FontWeight.w400),
                        keyboardType: TextInputType.number,
                      ),

                      size20h,
                      CommonButtonWidget(
                        title: 'Verify OTP',
                        onTap:
                            otpCode.length == 6
                                ? () {
                                  if (formKey.currentState!.validate()) {
                                    otpCtrl.otpVerifyAPI(
                                      context,
                                      widget.uid,
                                      widget.password,
                                      otpCode,
                                    );
                                  }
                                }
                                : null,
                        textColor:
                            otpCode.length == 6
                                ? Colors.white
                                : AppColors.grey777777,
                      ),
                      size20h,
                      Center(
                        child: InkWell(
                          onTap: () {
                            // handle resend code
                          },
                          child: customText(
                            text: "Resend Code",
                            fontSize: 16.sp,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                      size40h,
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
