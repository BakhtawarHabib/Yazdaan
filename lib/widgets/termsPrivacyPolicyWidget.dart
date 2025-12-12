import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yazdaan/constants/app_colors.dart';

class PrivacyPolicyTermsWidget extends StatefulWidget {
  const PrivacyPolicyTermsWidget({super.key});

  @override
  State<PrivacyPolicyTermsWidget> createState() =>
      _PrivacyPolicyTermsWidgetState();
}

class _PrivacyPolicyTermsWidgetState extends State<PrivacyPolicyTermsWidget> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Center(
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w300,
              color: isDark ? AppColors.grey777777 : AppColors.grey666666,
            ),
            children: [
              const TextSpan(
                text: "You acknowledge that you’ve read and agree to our ",
              ),
              TextSpan(
                text: "Privacy Policy",
                style: TextStyle(
                  decoration: TextDecoration.underline,
                  color: isDark ? AppColors.grey777777 : AppColors.grey666666,
                ),
                recognizer:
                    TapGestureRecognizer()
                      ..onTap = () {
                        // TODO: Handle Privacy Policy tap
                      },
              ),
              const TextSpan(text: " and "),
              TextSpan(
                text: "Terms of Service",
                style: TextStyle(
                  decoration: TextDecoration.underline,
                  color: isDark ? AppColors.grey777777 : AppColors.grey666666,
                ),
                recognizer: TapGestureRecognizer()..onTap = () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
