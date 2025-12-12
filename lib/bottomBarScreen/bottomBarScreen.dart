import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:svg_flutter/svg.dart';
import 'package:yazdaan/bottomBarScreen/profileSection/accountScreen.dart';
import 'package:yazdaan/bottomBarScreen/dashBoardScreen.dart';
import 'package:yazdaan/bottomBarScreen/financialHistoryScreen.dart';
import 'package:yazdaan/bottomBarScreen/requests/requestsScreen.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/myReferences/MyReferencesScreen.dart';

class CustomBottomBarScreen extends StatefulWidget {
  @override
  _CustomBottomBarScreenState createState() => _CustomBottomBarScreenState();
}

class _CustomBottomBarScreenState extends State<CustomBottomBarScreen> {
  int currentIndex = 0;

  final List<Widget> pages = [
    const DashboardScreen(),
    FinancialHistoryScreen(),
    MyReferencesScreen(),
    RequestScreen(),
    AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: IndexedStack(index: currentIndex, children: pages),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: isDark ? AppColors.black161616 : AppColors.whiteFFFFFF,
        currentIndex: currentIndex,
        selectedItemColor: AppColors.primaryColor,

        selectedFontSize: 12.sp,
        unselectedItemColor:
            isDark ? AppColors.grey555555 : AppColors.grey777777,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: [
          BottomNavigationBarItem(
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  "assets/icons/dashboard.svg",
                  height: 18.h,
                  width: 18.w,
                  color:
                      currentIndex == 0
                          ? AppColors.primaryColor
                          : isDark
                          ? AppColors.grey555555
                          : AppColors.grey777777,
                ),
                size2h,
              ],
            ),
            label: "Dashboard",
          ),

          BottomNavigationBarItem(
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  "assets/icons/history.svg",
                  height: 18.h,
                  width: 18.w,
                  color:
                      currentIndex == 1
                          ? AppColors.primaryColor
                          : isDark
                          ? AppColors.grey555555
                          : AppColors.grey777777,
                ),
                size2h,
              ],
            ),
            label: "History",
          ),

          BottomNavigationBarItem(
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  "assets/icons/users.svg",
                  height: 18.h,
                  width: 18.w,
                  color:
                      currentIndex == 2
                          ? AppColors.primaryColor
                          : isDark
                          ? AppColors.grey555555
                          : AppColors.grey777777,
                ),
                size2h,
              ],
            ),
            label: "Users",
          ),

          BottomNavigationBarItem(
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  "assets/icons/requests.svg",
                  height: 18.h,
                  width: 18.w,
                  color:
                      currentIndex == 3
                          ? AppColors.primaryColor
                          : isDark
                          ? AppColors.grey555555
                          : AppColors.grey777777,
                ),
                size2h,
              ],
            ),
            label: "Requests",
          ),

          BottomNavigationBarItem(
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  "assets/icons/account_icon.svg",
                  height: 18.h,
                  width: 18.w,
                  color:
                      currentIndex == 4
                          ? AppColors.primaryColor
                          : isDark
                          ? AppColors.grey555555
                          : AppColors.grey777777,
                ),
                size2h,
              ],
            ),
            label: "Account",
          ),
        ],
      ),
    );
  }
}
