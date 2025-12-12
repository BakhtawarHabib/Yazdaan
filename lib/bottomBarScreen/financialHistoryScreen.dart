import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/route_manager.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:yazdaan/bottomBarScreen/totalProfitDetailList.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';

class FinancialHistoryScreen extends StatefulWidget {
  const FinancialHistoryScreen({super.key});

  @override
  State<FinancialHistoryScreen> createState() => _FinancialHistoryScreenState();
}

class _FinancialHistoryScreenState extends State<FinancialHistoryScreen> {
  int selectedFilter = 0;

  final filters = [
    "All Transactions",
    "Withdraw",
    "Deposit",
    "Rollover",
    "Transfer",
    "Received",
  ];

  final transactions = [
    {
      "type": "Rollover",
      "date": "17 Sep, 2025",
      "amount": 1234.00,
      "isCredit": true,
    },
    {
      "type": "Withdrawal",
      "date": "17 Sep, 2025",
      "amount": 1234.00,
      "isCredit": false,
    },
    {
      "type": "Transfer",
      "date": "17 Sep, 2025",
      "amount": 1234.00,
      "isCredit": false,
    },
    {
      "type": "Deposit",
      "date": "17 Sep, 2025",
      "amount": 1234.00,
      "isCredit": true,
    },
    {
      "type": "Deposit",
      "date": "17 Sep, 2025",
      "amount": 1234.00,
      "isCredit": true,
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        size10w,
                        CircleAvatar(),
                        size10w,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                customText(
                                  text: "Welcome back ",

                                  fontSize: 14.sp,
                                  color:
                                      isDark
                                          ? AppColors.grey666666
                                          : AppColors.grey777777,
                                ),
                                const Text("👋"),
                              ],
                            ),
                            customText(
                              text: "Hammad",

                              fontWeight: FontWeight.bold,
                              fontSize: 16.sp,
                              color:
                                  isDark
                                      ? AppColors.whiteFFFFFF
                                      : AppColors.black111111,
                            ),
                          ],
                        ),
                      ],
                    ),
                    SvgPicture.asset(
                      "assets/icons/notification_icon.svg",
                      color: isDark ? Colors.white : null,
                    ),
                  ],
                ),

                size30h,
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Get.to(() => TotalProfitDetailListScreen());
                        },
                        child: _summaryCard(
                          title: "Total Profit/Dividend",
                          value: "PKR 50,000",
                          subtitle: "+10% this month",
                          icon: "assets/icons/arrow_insert.svg",
                          subtitleColor: AppColors.primaryColor,
                          isDark: isDark,
                        ),
                      ),
                      size10w,
                      _summaryCard(
                        title: "Total Rollover",
                        value: "PKR 250,000",
                        subtitle: "Last Aug 20, 2025",
                        isDark: isDark,
                      ),
                      size10w,
                      _summaryCard(
                        title: "Total Deposit",
                        value: "PKR 400,000",
                        subtitle: "Last Aug 20, 2025",
                        isDark: isDark,
                      ),
                      size15w,
                      _summaryCard(
                        title: "Total Withdraw",
                        value: "PKR 200,000",
                        subtitle: "Last Aug 20, 2025",
                        isDark: isDark,
                      ),
                      size10w,
                      _summaryCard(
                        title: "Total Transferred",
                        value: "PKR 50,000",
                        subtitle: "Last Aug 20, 2025",
                        isDark: isDark,
                      ),
                      size10w,
                      _summaryCard(
                        title: "Total Recieved",
                        value: "PKR 400,000",
                        subtitle: "Last Aug 20, 2025",
                        isDark: isDark,
                      ),
                    ],
                  ),
                ),

                size30h,

                /// Transaction List Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    customText(
                      text: "Transactions List",
                      fontSize: 16.sp,
                      color:
                          isDark
                              ? AppColors.whiteFFFFFF
                              : AppColors.black111111,
                    ),
                    Container(
                      height: 28.h,
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          customText(
                            text: "Date Range",
                            fontSize: 12.sp,
                            color: isDark ? Colors.white70 : Colors.black87,
                          ),
                          Icon(
                            Icons.keyboard_arrow_down,
                            color: isDark ? Colors.white70 : Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                size20h,

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(filters.length, (index) {
                      final selected = selectedFilter == index;
                      return GestureDetector(
                        onTap: () => setState(() => selectedFilter = index),
                        child: Container(
                          height: 27.h,
                          alignment: Alignment.center,
                          margin: EdgeInsets.only(right: 10.w),
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          decoration: BoxDecoration(
                            color:
                                selected
                                    ? (isDark
                                        ? AppColors.whiteFFFFFF
                                        : Colors.black)
                                    : Colors.transparent,
                            borderRadius: BorderRadius.circular(6.r),
                            border: Border.all(
                              color:
                                  selected && isDark
                                      ? Colors.white
                                      : selected && !isDark
                                      ? Colors.black
                                      : isDark
                                      ? AppColors.grey232323
                                      : AppColors.greyEAEAEA,
                            ),
                          ),
                          child: customText(
                            text: filters[index],
                            fontSize: 12.sp,
                            color:
                                selected && isDark
                                    ? Colors.black
                                    : selected && !isDark
                                    ? Colors.white
                                    : isDark
                                    ? AppColors.grey777777
                                    : AppColors.grey666666,

                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }),
                  ),
                ),

                size20h,
                Column(
                  children:
                      transactions.map((t) {
                        final isCredit = t['isCredit'] as bool;
                        final bgColor =
                            isCredit
                                ? AppColors.greenCAFFFE.withOpacity(0.3)
                                : Colors.red.withOpacity(0.1);
                        final icon =
                            isCredit
                                ? Icons.arrow_upward
                                : Icons.arrow_downward;
                        return Container(
                          margin: EdgeInsets.only(bottom: 12.h),
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 16.h,
                          ),
                          decoration: BoxDecoration(
                            color:
                                isDark ? AppColors.black161616 : Colors.white,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                              color:
                                  isDark
                                      ? AppColors.grey232323
                                      : AppColors.greyEAEAEA,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 40.h,
                                    width: 40.h,
                                    decoration: BoxDecoration(
                                      color: bgColor,
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                    child: Icon(
                                      icon,
                                      color:
                                          isCredit
                                              ? AppColors.primaryColor
                                              : Colors.redAccent,
                                    ),
                                  ),
                                  size10w,
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      customText(
                                        text: t['type'].toString(),
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.sp,
                                        color:
                                            isDark
                                                ? Colors.white
                                                : AppColors.black111111,
                                      ),
                                      customText(
                                        text: t['date'].toString(),
                                        fontSize: 12.sp,
                                        color:
                                            isDark
                                                ? AppColors.grey777777
                                                : AppColors.grey666666,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              customText(
                                text: "PKR ${t['amount']!.toString()}",
                                fontWeight: FontWeight.w500,
                                fontSize: 14.sp,
                                color:
                                    isCredit
                                        ? AppColors.primaryColor
                                        : AppColors.redC43333,
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                ),
                size70h,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _summaryCard({
    required String title,
    required String value,
    required String subtitle,
    Color? subtitleColor,
    String? icon,

    required bool isDark,
  }) {
    return Container(
      height: 120.h,
      width: 160.w,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.black161616 : Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isDark ? AppColors.grey232323 : AppColors.greyEAEAEA,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          customText(
            text: title,
            fontSize: 12.sp,
            color: isDark ? AppColors.grey777777 : AppColors.grey666666,
          ),
          size5h,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              customText(
                text: value,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: isDark ? AppColors.whiteF1F2EC : AppColors.black111111,
              ),
              size5h,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  customText(
                    text: subtitle,
                    fontSize: 10.sp,
                    color:
                        subtitleColor ??
                        (isDark ? AppColors.grey777777 : AppColors.grey666666),
                  ),
                  if (icon != null) SvgPicture.asset(icon),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
