import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yazdaan/bottomBarScreen/changeRequest/changeRequestScreen.dart';
import 'package:yazdaan/bottomBarScreen/widgets/withdrawalBottomSheet.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';
import 'package:yazdaan/widgets/common_button_widget.dart';

void showRequestTypeBottomSheet(BuildContext context, bool isDark) {
  String selectedType = "Withdrawal Request";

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
                // Top handle bar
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
                  text: "Request Type",
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                  color: isDark ? Colors.white : AppColors.black111111,
                ),
                size5h,

                // Subtitle
                customText(
                  text: "Choose the type of request you want to submit.",
                  fontSize: 13.sp,
                  color: isDark ? AppColors.grey777777 : AppColors.grey666666,
                ),
                size20h,

                Divider(
                  color:
                      isDark
                          ? AppColors.grey666666.withOpacity(0.2)
                          : AppColors.grey777777.withOpacity(0.2),
                  thickness: 0.5,
                ),
                size15h,

                // Withdrawal Request option
                GestureDetector(
                  onTap:
                      () => setState(() => selectedType = "Withdrawal Request"),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 14.h,
                    ),
                    margin: EdgeInsets.only(bottom: 12.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color:
                            selectedType == "Withdrawal Request"
                                ? AppColors.primaryColor
                                : isDark
                                ? AppColors.grey232323
                                : AppColors.greyEAEAEA,
                      ),
                      color:
                          selectedType == "Withdrawal Request"
                              ? AppColors.primaryColor.withOpacity(0.06)
                              : Colors.transparent,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              customText(
                                text: "Withdrawal Request",
                                fontWeight: FontWeight.w500,
                                fontSize: 15.sp,
                                color:
                                    isDark
                                        ? Colors.white
                                        : AppColors.black111111,
                              ),
                              size5h,
                              customText(
                                text:
                                    "Submit a request to withdraw your profit or capital.",
                                fontSize: 13.sp,
                                color:
                                    isDark
                                        ? AppColors.grey777777
                                        : AppColors.grey666666,
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          selectedType == "Withdrawal Request"
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off,
                          color:
                              selectedType == "Withdrawal Request"
                                  ? AppColors.primaryColor
                                  : isDark
                                  ? AppColors.whiteFFFFFF
                                  : AppColors.black111111,
                          size: 22.sp,
                        ),
                      ],
                    ),
                  ),
                ),

                // Change Request option
                GestureDetector(
                  onTap: () => setState(() => selectedType = "Change Request"),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 14.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color:
                            selectedType == "Change Request"
                                ? AppColors.primaryColor
                                : isDark
                                ? AppColors.grey232323
                                : AppColors.greyEAEAEA,
                      ),
                      color:
                          selectedType == "Change Request"
                              ? AppColors.primaryColor.withOpacity(0.06)
                              : Colors.transparent,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              customText(
                                text: "Change Request",
                                fontWeight: FontWeight.w500,
                                fontSize: 15.sp,
                                color:
                                    isDark
                                        ? Colors.white
                                        : AppColors.black111111,
                              ),
                              size5h,
                              customText(
                                text:
                                    "Submit a request to update your account or profile details.",
                                fontSize: 13.sp,
                                color:
                                    isDark
                                        ? AppColors.grey777777
                                        : AppColors.grey666666,
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          selectedType == "Change Request"
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off,
                          color:
                              selectedType == "Change Request"
                                  ? AppColors.primaryColor
                                  : isDark
                                  ? AppColors.whiteFFFFFF
                                  : AppColors.black111111,
                          size: 22.sp,
                        ),
                      ],
                    ),
                  ),
                ),

                size20h,

                // Proceed button
                CommonButtonWidget(
                  title: "Proceed",
                  onTap: () {
                    Navigator .pop(context, false);
                    if (selectedType == "Withdrawal Request") {
                      showWithdrawalRequestSheet(context, isDark);
                    } else {
                      Get.to(() => AccountChangeRequestScreen());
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
