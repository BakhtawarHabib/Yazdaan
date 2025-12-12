import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:yazdaan/bottomBarScreen/widgets/cancelSheet.dart';
import 'package:yazdaan/bottomBarScreen/widgets/requestTypeBottomSheet.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';

class MyReferencesScreen extends StatefulWidget {
  const MyReferencesScreen({super.key});

  @override
  State<MyReferencesScreen> createState() => _MyReferencesScreenState();
}

class _MyReferencesScreenState extends State<MyReferencesScreen> {
  int selectedFilter = 0;
  bool isExpanded = false;

  final filters = ["Withdraw Requests", "Change Requests"];

  final transactions = [
    {
      "type": "Profit Withdrawal",
      "date": "17 Sep, 2025",
      "amount": 1234.00,
      "withdrawal": true,
    },
    {
      "type": "Profit Withdrawal",
      "date": "17 Sep, 2025",
      "amount": 1234.00,
      "withdrawal": false,
    },
    {
      "type": "Profit Withdrawal",
      "date": "17 Sep, 2025",
      "amount": 1234.00,
      "withdrawal": true,
    },
    {
      "type": "Profit Withdrawal",
      "date": "17 Sep, 2025",
      "amount": 1234.00,
      "withdrawal": false,
    },
    {
      "type": "Profit Withdrawal",
      "date": "17 Sep, 2025",
      "amount": 1234.00,
      "withdrawal": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                size20h,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        customText(
                          text: "My References",
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : AppColors.black111111,
                        ),
                        InkWell(
                          child: SvgPicture.asset(
                            "assets/icons/notification_icon.svg",
                          ),
                        ),
                      ],
                    ),
                    size5h,
                    customText(
                      text:
                          "A complete detail of your references and\nsub-references  there total capital, profits and more.",
                      color:
                          isDark ? AppColors.grey777777 : AppColors.grey666666,
                      fontSize: 12.sp,
                    ),
                  ],
                ),
                size20h,
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 81.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            customText(
                              text: "Total References",
                              fontSize: 12.sp,
                              color:
                                  isDark
                                      ? AppColors.grey777777
                                      : AppColors.grey666666,
                            ),
                            customText(
                              text: "10",
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w600,
                              color:
                                  isDark
                                      ? AppColors.whiteFFFFFF
                                      : AppColors.black111111,
                            ),
                          ],
                        ),
                      ),
                    ),
                    size10w,
                    Expanded(
                      child: Container(
                        height: 81.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            customText(
                              text: "Sub-References",
                              fontSize: 12.sp,
                              color:
                                  isDark
                                      ? AppColors.grey777777
                                      : AppColors.grey666666,
                            ),
                            customText(
                              text: "20",
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w600,
                              color:
                                  isDark
                                      ? AppColors.whiteFFFFFF
                                      : AppColors.black111111,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                size20h,
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 81.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            customText(
                              text: "Accumulative Capital",
                              fontSize: 12.sp,
                              color:
                                  isDark
                                      ? AppColors.grey777777
                                      : AppColors.grey666666,
                            ),
                            customText(
                              text: "50,000",
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                    size10w,
                    Expanded(
                      child: Container(
                        height: 81.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            customText(
                              text: "All references Closing",
                              fontSize: 12.sp,
                              color:
                                  isDark
                                      ? AppColors.grey777777
                                      : AppColors.grey666666,
                            ),
                            customText(
                              text: "30",
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w600,
                              color:
                                  isDark
                                      ? AppColors.whiteFFFFFF
                                      : AppColors.black111111,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
