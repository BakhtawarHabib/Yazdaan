import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:svg_flutter/svg.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';
import 'package:yazdaan/widgets/common_button_widget.dart';
import 'package:yazdaan/widgets/customTextFieldWidget.dart';
import 'package:yazdaan/widgets/expandableWidgetChangeRequest.dart';

class AccountChangeRequestScreen extends StatefulWidget {
  const AccountChangeRequestScreen({super.key});

  @override
  State<AccountChangeRequestScreen> createState() =>
      _AccountChangeRequestScreenState();
}

class _AccountChangeRequestScreenState
    extends State<AccountChangeRequestScreen> {
  bool profileExpanded = true;
  bool bankExpanded = false;

  // Controllers
  final nameController = TextEditingController(text: "Hammad Mahmood");
  final emailController = TextEditingController(text: "hammad@gmail.com");
  final cnicController = TextEditingController(text: "32401-1234567-4");
  final addressController = TextEditingController(
    text: "742 Evergreen Terrace, Springfield, IL 627...",
  );

  final accountHolderController = TextEditingController(
    text: "Muhammad Ali Khan",
  );
  final bankNameController = TextEditingController(
    text: "UBL (United Bank Limited)",
  );
  final ibanController = TextEditingController(
    text: "PK36HABB0000123456789101",
  );
  final accountNumberController = TextEditingController(text: "0012345678910");
  final branchCodeController = TextEditingController(text: "0342");

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDark ? Colors.white : Colors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: customText(
          text: "Account Change Request",
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.white : AppColors.black111111,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExpandableHeaderWidget(
                title: "Profile Details",
                expanded: profileExpanded,
                isDark: isDark,
                onTap:
                    () => setState(() {
                      profileExpanded = !profileExpanded;
                      if (profileExpanded) bankExpanded = false;
                    }),
              ),
              if (profileExpanded) _profileDetailsForm(isDark),

              size15h,

              ExpandableHeaderWidget(
                title: "Bank Account Details",
                expanded: bankExpanded,
                isDark: isDark,
                onTap:
                    () => setState(() {
                      bankExpanded = !bankExpanded;
                      if (bankExpanded) profileExpanded = false;
                    }),
              ),

              if (bankExpanded) _bankDetailsForm(isDark),

              size60h,
              CommonButtonWidget(title: "Submit Change Request", onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileDetailsForm(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        size20h,
        CustomTextFieldWidget(
          label: "Name",
          controller: nameController,
          isDark: isDark,
          hasIcon: true,
          iconPath: "assets/icons/user.svg",
        ),
        CustomTextFieldWidget(
          label: "Email",
          controller: emailController,
          isDark: isDark,
          hasIcon: true,
          iconPath: "assets/icons/email.svg",
        ),
        CustomTextFieldWidget(
          label: "CNIC",
          controller: cnicController,
          isDark: isDark,
          hasIcon: true,
          iconPath: "assets/icons/cnic.svg",
        ),
        CustomTextFieldWidget(
          label: "Address",
          controller: addressController,
          isDark: isDark,
          hasIcon: true,
          iconPath: "assets/icons/location.svg",
        ),
      ],
    );
  }

  // =================== BANK ACCOUNT FORM ===================
  Widget _bankDetailsForm(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        size20h,
        CustomTextFieldWidget(
          label: "Account Holder Name",
          controller: accountHolderController,
          isDark: isDark,
        ),
        CustomTextFieldWidget(
          label: "Bank Name",
          controller: bankNameController,
          isDark: isDark,
        ),
        CustomTextFieldWidget(
          label: "IBAN",
          controller: ibanController,
          isDark: isDark,
        ),
        Row(
          children: [
            Expanded(
              child: CustomTextFieldWidget(
                label: "Account Number",
                controller: accountNumberController,
                isDark: isDark,
              ),
            ),
            size10w,
            Expanded(
              child: CustomTextFieldWidget(
                label: "Branch Code",
                controller: branchCodeController,
                isDark: isDark,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
