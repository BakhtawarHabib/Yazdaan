import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';
import 'package:yazdaan/widgets/common_button_widget.dart';

void showCancelRequestBottomSheet(BuildContext context, bool isDark) {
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
                size10h,
                customText(
                  text: "Cancel Request",
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                  color: AppColors.redC43333,
                ),
                size5h,

                customText(
                  text:
                      "Are you sure you want to cancel your withdraw request?",
                  fontSize: 12.sp,
                  color: isDark ? AppColors.grey777777 : AppColors.grey666666,
                ),
                size20h,
                CommonButtonWidget(
                  title: "Yes, Cancel",
                  backGroundColor: AppColors.redC43333,
                  onTap: () {
                    Get.back();
                  },
                ),
                size10h,
                CommonButtonWidget(
                  title: "Cancel",
                  borderColor: AppColors.greyEAEAEA,
                  backGroundColor: AppColors.whiteFFFFFF,
                  textColor: AppColors.black111111,
                  onTap: () {
                    Get.back();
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
