import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:yazdaan/bottomBarScreen/profileSection/accountController.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';
import 'package:yazdaan/widgets/accountSettingTextField.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  AccountController accountController = Get.put(AccountController());

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      accountController.fetchUserData(
        context,
      ); // Fetch data when the screen is loaded
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GetBuilder<AccountController>(
      builder: (controller) {
        if (controller.isLoading) {
          return Center(
            child: CircularProgressIndicator(),
          ); // Show loading indicator while data is being fetched
        }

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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            customText(
                              text: "Account Settings",
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w600,
                              color:
                                  isDark
                                      ? AppColors.whiteFFFFFF
                                      : AppColors.black111111,
                            ),
                            customText(
                              text: "Manage your profile and security settings",
                              color:
                                  isDark
                                      ? AppColors.grey777777
                                      : AppColors.grey666666,
                              fontSize: 12.sp,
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
                    Container(
                      width: Get.width,
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.black161616 : Colors.white,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      padding: EdgeInsets.only(
                        left: 20,
                        right: 20,
                        top: 15,
                        bottom: 10,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          customText(
                            text: "Profile Details",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color:
                                isDark
                                    ? AppColors.whiteFFFFFF
                                    : AppColors.black111111,
                          ),
                          size20h,
                          AccountSettingField(
                            label: "Email Address",
                            hintText: controller.user?.email ?? '',
                            controller: TextEditingController(
                              text: controller.user?.email ?? '',
                            ),
                            isDark: isDark,
                            hasIcon: true,
                            iconPath: "assets/icons/email.svg",
                          ),
                          AccountSettingField(
                            label: "Full Name",
                            hintText: controller.user?.name ?? '',
                            controller: TextEditingController(
                              text: controller.user?.name ?? '',
                            ),
                            isDark: isDark,
                            hasIcon: true,
                            iconPath: "assets/icons/user.svg",
                          ),
                          AccountSettingField(
                            label: "Father’s Name",
                            hintText: controller.user?.nextOfKin.fullName ?? '',
                            controller: TextEditingController(
                              text: controller.user?.nextOfKin.fullName ?? '',
                            ),
                            isDark: isDark,
                            hasIcon: true,
                            iconPath: "assets/icons/user.svg",
                          ),
                          AccountSettingField(
                            label: "CNIC",
                            hintText: controller.user?.identityValue ?? '',
                            controller: TextEditingController(
                              text: controller.user?.identityValue ?? '',
                            ),
                            isDark: isDark,
                            hasIcon: true,
                            iconPath: "assets/icons/cnic.svg",
                          ),
                        ],
                      ),
                    ),
                    size20h,
                    // Security Details
                    Container(
                      width: Get.width,
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.black161616 : Colors.white,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      padding: EdgeInsets.only(
                        left: 20,
                        right: 20,
                        top: 15,
                        bottom: 10,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          customText(
                            text: "Security Details",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color:
                                isDark
                                    ? AppColors.whiteFFFFFF
                                    : AppColors.black111111,
                          ),
                          size20h,
                          AccountSettingField(
                            label: "Password",
                            hintText: "••••••••••••••••••",
                            controller: TextEditingController(),
                            isDark: isDark,
                            hasIcon: true,
                            iconPath: "assets/icons/password_icon.svg",
                          ),
                          AccountSettingField(
                            label: "Phone Number",
                            hintText: controller.user?.contact ?? '',
                            controller: TextEditingController(
                              text: controller.user?.contact ?? '',
                            ),
                            isDark: isDark,
                            hasIcon: true,
                            iconPath: "assets/icons/phone.svg",
                          ),
                        ],
                      ),
                    ),
                    size20h,
                    // Next of Kin Details
                    Container(
                      width: Get.width,
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.black161616 : Colors.white,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      padding: EdgeInsets.only(
                        left: 20,
                        right: 20,
                        top: 15,
                        bottom: 10,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          customText(
                            text: "Next of Kin Details",
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color:
                                isDark
                                    ? AppColors.whiteFFFFFF
                                    : AppColors.black111111,
                          ),
                          size20h,
                          AccountSettingField(
                            label: "Full Name",
                            hintText: controller.user?.nextOfKin.fullName ?? '',
                            controller: TextEditingController(
                              text: controller.user?.nextOfKin.fullName ?? '',
                            ),
                            isDark: isDark,
                            hasIcon: true,
                            iconPath: "assets/icons/user.svg",
                          ),
                          AccountSettingField(
                            label: "Relationship",
                            hintText: controller.user?.nextOfKin.relation ?? '',
                            controller: TextEditingController(
                              text: controller.user?.nextOfKin.relation ?? '',
                            ),
                            isDark: isDark,
                            hasIcon: true,
                            iconPath: "assets/icons/relation.svg",
                          ),
                          // AccountSettingField(
                          //   label: "Email Address",
                          //   hintText: controller.user?.nextOfKin.number ?? '',
                          //   controller: TextEditingController(
                          //     text: controller.user?.nextOfKin.number ?? '',
                          //   ),
                          //   isDark: isDark,
                          //   hasIcon: true,
                          //   iconPath: "assets/icons/email.svg",
                          // ),
                          AccountSettingField(
                            label: "Phone Number",
                            hintText: controller.user?.nextOfKin.number ?? '',
                            controller: TextEditingController(
                              text: controller.user?.nextOfKin.number ?? '',
                            ),
                            isDark: isDark,
                            hasIcon: true,
                            iconPath: "assets/icons/phone.svg",
                          ),
                        ],
                      ),
                    ),
                    size100h,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
