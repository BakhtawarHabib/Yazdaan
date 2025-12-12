import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';
import 'package:yazdaan/widgets/common_button_widget.dart';

void showWithdrawalRequestSheet(BuildContext context, bool isDark) {
  String selectedType = "Capital";
  final TextEditingController amountController = TextEditingController();

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: isDark ? AppColors.black161616 : Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          left: 20.w,
          right: 20.w,
          top: 16.h,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20.h,
        ),
        child: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: AppColors.grey605B5B.withOpacity(0.20),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
                size20h,

                // Title
                customText(
                  text: "Withdrawal Requests",
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                  color: isDark ? Colors.white : AppColors.black111111,
                ),
                size5h,

                customText(
                  text:
                      "Submit a withdrawal request for your profit or capital. Your remaining balance will be updated automatically.",
                  fontSize: 13.sp,
                  color: isDark ? AppColors.grey777777 : AppColors.grey666666,
                ),
                size20h,

                // Total Available Capital
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 14.h,
                  ),
                  decoration: BoxDecoration(
                    color:
                        isDark ? AppColors.black161616 : AppColors.whiteFFFFFF,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color:
                          isDark ? AppColors.grey232323 : AppColors.greyEAEAEA,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      customText(
                        text: "Total Available Capital:",
                        fontSize: 14.sp,
                        color:
                            isDark
                                ? AppColors.grey777777
                                : AppColors.grey666666,
                      ),
                      customText(
                        text: "PKR 98,000",
                        fontWeight: FontWeight.w600,
                        fontSize: 20.sp,
                        color: AppColors.primaryColor,
                      ),
                    ],
                  ),
                ),

                size20h,
                Divider(
                  color:
                      isDark
                          ? AppColors.grey666666.withOpacity(0.20)
                          : AppColors.grey777777.withOpacity(0.20),
                  thickness: 0.5,
                ),
                size10h,

                customText(
                  text: "Type of Withdrawal",

                  fontSize: 14.sp,
                  color: isDark ? Colors.white : AppColors.black111111,
                ),
                SizedBox(height: 10.h),

                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => selectedType = "Profit"),
                        child: Container(
                          height: 42.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color:
                                  isDark
                                      ? AppColors.grey232323
                                      : AppColors.greyEAEAEA,
                            ),
                            color: Colors.transparent,
                          ),
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                selectedType == "Profit"
                                    ? Icons.radio_button_checked
                                    : Icons.radio_button_off,
                                size: 20.sp,
                                color:
                                    selectedType == "Profit"
                                        ? AppColors.primaryColor
                                        : isDark
                                        ? AppColors.whiteFFFFFF
                                        : AppColors.black111111,
                              ),
                              size5w,
                              customText(
                                text: "Profit",
                                fontSize: 12.sp,
                                color:
                                    isDark
                                        ? Colors.white
                                        : AppColors.black111111,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => selectedType = "Capital"),
                        child: Container(
                          height: 42.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color:
                                  isDark
                                      ? AppColors.grey232323
                                      : AppColors.greyEAEAEA,
                            ),
                            color: Colors.transparent,
                          ),
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                selectedType == "Capital"
                                    ? Icons.radio_button_checked
                                    : Icons.radio_button_off,
                                size: 20.sp,
                                color:
                                    selectedType == "Capital"
                                        ? AppColors.primaryColor
                                        : isDark
                                        ? AppColors.whiteFFFFFF
                                        : AppColors.black111111,
                              ),
                              size5w,
                              customText(
                                text: "Capital",
                                fontSize: 14.sp,
                                color:
                                    isDark
                                        ? Colors.white
                                        : AppColors.black111111,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                size20h,
                customText(
                  text: "Enter amount (PKR)",
                  fontSize: 14.sp,
                  color: isDark ? Colors.white : AppColors.black111111,
                ),
                size10h,

                TextFormField(
                  controller: amountController,
                  keyboardType: TextInputType.number,
                  style: TextStyle(
                    color: isDark ? Colors.white : AppColors.black111111,
                    fontSize: 14.sp,
                  ),
                  decoration: InputDecoration(
                    hintText: "Enter amount (PKR)",
                    hintStyle: TextStyle(
                      color:
                          isDark ? AppColors.grey777777 : AppColors.grey666666,
                      fontSize: 14.sp,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 14.h,
                    ),
                    filled: true,
                    fillColor: Colors.transparent,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(
                        color:
                            isDark
                                ? AppColors.grey232323
                                : AppColors.greyEAEAEA,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(
                        color:
                            isDark
                                ? AppColors.grey232323
                                : AppColors.greyEAEAEA,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(color: AppColors.primaryColor),
                    ),
                  ),
                ),

                size20h,

                CommonButtonWidget(
                  title: "Submit Request",
                  onTap: () {
                    if (amountController.text.isEmpty) {
                      Get.snackbar("Error", "Please enter an amount");
                    } else {
                      Get.back();
                      Get.snackbar(
                        "Success",
                        "$selectedType withdrawal request submitted successfully",
                      );
                    }
                  },
                ),
                size20h,
              ],
            );
          },
        ),
      );
    },
  );
}
