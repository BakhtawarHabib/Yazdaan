import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';

class TotalProfitDetailListScreen extends StatefulWidget {
  const TotalProfitDetailListScreen({super.key});

  @override
  State<TotalProfitDetailListScreen> createState() =>
      _TotalProfitDetailListScreenState();
}

class _TotalProfitDetailListScreenState
    extends State<TotalProfitDetailListScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: customText(
          text: "Total Profit / Dividend",
          fontWeight: FontWeight.w500,
          fontSize: 20.sp,
          color: isDark ? Colors.white : AppColors.black111111,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: List.generate(4, (index) {
                    return Container(
                      margin: EdgeInsets.only(bottom: 15.h),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 16.h,
                      ),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.black161616 : Colors.white,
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
                              size10w,
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  customText(
                                    text: "17 Sep, 2025",
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14.sp,
                                    color:
                                        isDark
                                            ? Colors.white
                                            : AppColors.black111111,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              customText(
                                text: "PKR 1,234.00",
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryColor,
                                fontSize: 14.sp,
                              ),
                              size10w,
                              Container(
                                width: 40.w,
                                height: 20.h,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color:
                                      isDark
                                          ? AppColors.black212426
                                          : AppColors.whiteFAFAFA,
                                ),
                                child: customText(
                                  text: "+20%",
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                ),
                size70h,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
