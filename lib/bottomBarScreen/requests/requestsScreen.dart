import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:yazdaan/bottomBarScreen/requests/requestController.dart';
import 'package:yazdaan/bottomBarScreen/widgets/cancelSheet.dart';
import 'package:yazdaan/bottomBarScreen/widgets/requestTypeBottomSheet.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';
import 'package:get/get.dart';

class RequestScreen extends StatefulWidget {
  const RequestScreen({super.key});

  @override
  State<RequestScreen> createState() => _RequestScreenState();
}

class _RequestScreenState extends State<RequestScreen> {
  int selectedFilter = 0;
  bool isExpanded = false;

  final filters = ["Withdraw Requests", "Change Requests"];
  RequestController requestController = Get.put(RequestController());
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      requestController.fetchRequestData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GetBuilder<RequestController>(
      builder: (controller) {
        if (controller.isLoading) {
          return Center(
            child: CircularProgressIndicator(),
          ); // Show loading indicator while data is being fetched
        }

        if (controller.requestData == null) {
          return Center(
            child: Text("No request data available"),
          ); // Handle case when data is not available
        }

        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    customText(
                      text: "Request History",
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppColors.black111111,
                    ),
                    size20h,
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(filters.length, (index) {
                          final selected = selectedFilter == index;
                          return GestureDetector(
                            onTap:
                                () => setState(() {
                                  selectedFilter = index;
                                  isExpanded =
                                      false; // reset expansion when changing tab
                                }),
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
                    if (selectedFilter == 0)
                      _withdrawalRequests(controller, isDark)
                    else
                      _changeRequestCard(controller, isDark),
                    size70h,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Displaying pending requests
  Column _withdrawalRequests(RequestController controller, bool isDark) {
    return Column(
      children:
          controller.requestData!.pending.map((t) {
            final bgColor =
                t.requestType == "transfer"
                    ? AppColors.greenCAFFFE.withOpacity(0.3)
                    : AppColors.orangeF68504.withOpacity(0.3);
            final icon =
                t.requestType == "transfer"
                    ? SvgPicture.asset(
                      "assets/icons/check_circle.svg",
                      height: 24.h,
                      width: 24.w,
                    )
                    : SvgPicture.asset(
                      "assets/icons/pending_icon.svg",
                      height: 24.h,
                      width: 24.w,
                    );
            return Container(
              margin: EdgeInsets.only(bottom: 12.h),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              decoration: BoxDecoration(
                color: isDark ? AppColors.black161616 : Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: isDark ? AppColors.grey232323 : AppColors.greyEAEAEA,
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
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: icon,
                      ),
                      size10w,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          customText(
                            text: t.requestType,
                            fontWeight: FontWeight.w500,
                            fontSize: 14.sp,
                            color:
                                isDark ? Colors.white : AppColors.black111111,
                          ),
                          customText(
                            text: t.requestDate,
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
                  Row(
                    children: [
                      customText(
                        text: "PKR ${t.amount.toString()}",
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
                        color: AppColors.primaryColor,
                      ),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
    );
  }

  // Displaying change request card
  Widget _changeRequestCard(RequestController controller, bool isDark) {
    return InkWell(
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () => setState(() => isExpanded = !isExpanded),
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: isDark ? AppColors.black161616 : Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isDark ? AppColors.grey232323 : AppColors.greyEAEAEA,
          ),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      height: 40.h,
                      width: 40.h,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.orangeF68504.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: SvgPicture.asset("assets/icons/pending_icon.svg"),
                    ),
                    size10w,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        customText(
                          text: "CNIC Change",
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          color: isDark ? Colors.white : AppColors.black111111,
                        ),
                        customText(
                          text: "17 Sep, 2025",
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
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => setState(() => isExpanded = !isExpanded),
                      child: Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        color:
                            isDark
                                ? AppColors.grey777777
                                : AppColors.grey666666,
                        size: 28.sp,
                      ),
                    ),
                    size5w,
                    InkWell(
                      onTap: () {
                        showCancelRequestBottomSheet(context, isDark);
                      },
                      child: SvgPicture.asset("assets/icons/delete_icon.svg"),
                    ),
                  ],
                ),
              ],
            ),
            if (isExpanded) ...[
              size10h,
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color:
                      isDark
                          ? AppColors.grey232323.withOpacity(0.3)
                          : AppColors.whiteFAFAFA,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    customText(
                      text: "New Details",
                      fontWeight: FontWeight.w600,
                      fontSize: 13.sp,
                      color: isDark ? Colors.white : AppColors.black111111,
                    ),
                    size6h,
                    customText(
                      text: "UBL – Muhammad Ali Khan – PK8UNIL0000456789123456",
                      fontSize: 12.sp,
                      color:
                          isDark ? AppColors.grey777777 : AppColors.grey666666,
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// class RequestScreen extends StatefulWidget {
//   const RequestScreen({super.key});

//   @override
//   State<RequestScreen> createState() => _RequestScreenState();
// }

// class _RequestScreenState extends State<RequestScreen> {
//   int selectedFilter = 0;
//   bool isExpanded = false; // 👈 for expand/collapse

//   final filters = ["Withdraw Requests", "Change Requests"];

//   final transactions = [
//     {
//       "type": "Profit Withdrawal",
//       "date": "17 Sep, 2025",
//       "amount": 1234.00,
//       "withdrawal": true,
//     },
//     {
//       "type": "Profit Withdrawal",
//       "date": "17 Sep, 2025",
//       "amount": 1234.00,
//       "withdrawal": false,
//     },
//     {
//       "type": "Profit Withdrawal",
//       "date": "17 Sep, 2025",
//       "amount": 1234.00,
//       "withdrawal": true,
//     },
//     {
//       "type": "Profit Withdrawal",
//       "date": "17 Sep, 2025",
//       "amount": 1234.00,
//       "withdrawal": false,
//     },
//     {
//       "type": "Profit Withdrawal",
//       "date": "17 Sep, 2025",
//       "amount": 1234.00,
//       "withdrawal": true,
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 size20h,
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         customText(
//                           text: "Request History",
//                           fontSize: 24.sp,
//                           fontWeight: FontWeight.w600,
//                           color: isDark ? Colors.white : AppColors.black111111,
//                         ),
//                         // InkWell(
//                         //   onTap:
//                         //       () => showRequestTypeBottomSheet(context, isDark),
//                         //   child: Container(
//                         //     height: 32.h,
//                         //     width: 32.w,
//                         //     decoration: BoxDecoration(
//                         //       color: AppColors.primaryColor,
//                         //       borderRadius: BorderRadius.circular(8.r),
//                         //     ),
//                         //     child: Icon(
//                         //       Icons.add,
//                         //       size: 18.sp,
//                         //       color: Colors.white,
//                         //     ),
//                         //   ),
//                         // ),
//                       ],
//                     ),
//                     size5h,
//                     customText(
//                       text:
//                           "Complete overview of all your submitted requests &\naccount changes.",
//                       color:
//                           isDark ? AppColors.grey777777 : AppColors.grey666666,
//                       fontSize: 12.sp,
//                     ),
//                   ],
//                 ),
//                 size20h,
//                 SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: Row(
//                     children: List.generate(filters.length, (index) {
//                       final selected = selectedFilter == index;
//                       return GestureDetector(
//                         onTap:
//                             () => setState(() {
//                               selectedFilter = index;
//                               isExpanded =
//                                   false; // reset expansion when changing tab
//                             }),
//                         child: Container(
//                           height: 27.h,
//                           alignment: Alignment.center,
//                           margin: EdgeInsets.only(right: 10.w),
//                           padding: EdgeInsets.symmetric(horizontal: 16.w),
//                           decoration: BoxDecoration(
//                             color:
//                                 selected
//                                     ? (isDark
//                                         ? AppColors.whiteFFFFFF
//                                         : Colors.black)
//                                     : Colors.transparent,
//                             borderRadius: BorderRadius.circular(6.r),
//                             border: Border.all(
//                               color:
//                                   selected && isDark
//                                       ? Colors.white
//                                       : selected && !isDark
//                                       ? Colors.black
//                                       : isDark
//                                       ? AppColors.grey232323
//                                       : AppColors.greyEAEAEA,
//                             ),
//                           ),
//                           child: customText(
//                             text: filters[index],
//                             fontSize: 12.sp,
//                             color:
//                                 selected && isDark
//                                     ? Colors.black
//                                     : selected && !isDark
//                                     ? Colors.white
//                                     : isDark
//                                     ? AppColors.grey777777
//                                     : AppColors.grey666666,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       );
//                     }),
//                   ),
//                 ),
//                 size20h,
//                 if (selectedFilter == 0)
//                   _withdrawalRequests(isDark)
//                 else
//                   _changeRequestCard(isDark),
//                 size70h,
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Column _withdrawalRequests(bool isDark) {
//     return Column(
//       children:
//           transactions.map((t) {
//             final isWithdrawal = t['withdrawal'] as bool;
//             final bgColor =
//                 isWithdrawal
//                     ? AppColors.greenCAFFFE.withOpacity(0.3)
//                     : AppColors.orangeF68504.withOpacity(0.3);
//             final icon =
//                 isWithdrawal
//                     ? SvgPicture.asset(
//                       "assets/icons/check_circle.svg",
//                       height: 24.h,
//                       width: 24.w,
//                     )
//                     : SvgPicture.asset(
//                       "assets/icons/pending_icon.svg",
//                       height: 24.h,
//                       width: 24.w,
//                     );
//             return Container(
//               margin: EdgeInsets.only(bottom: 12.h),
//               padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//               decoration: BoxDecoration(
//                 color: isDark ? AppColors.black161616 : Colors.white,
//                 borderRadius: BorderRadius.circular(16.r),
//                 border: Border.all(
//                   color: isDark ? AppColors.grey232323 : AppColors.greyEAEAEA,
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         height: 40.h,
//                         width: 40.h,
//                         alignment: Alignment.center,
//                         decoration: BoxDecoration(
//                           color: bgColor,
//                           borderRadius: BorderRadius.circular(12.r),
//                         ),
//                         child: icon,
//                       ),
//                       size10w,
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           customText(
//                             text: t['type'].toString(),
//                             fontWeight: FontWeight.w500,
//                             fontSize: 14.sp,
//                             color:
//                                 isDark ? Colors.white : AppColors.black111111,
//                           ),
//                           customText(
//                             text: t['date'].toString(),
//                             fontSize: 12.sp,
//                             color:
//                                 isDark
//                                     ? AppColors.grey777777
//                                     : AppColors.grey666666,
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   Row(
//                     children: [
//                       customText(
//                         text: "PKR ${t['amount']!.toString()}",
//                         fontWeight: FontWeight.w500,
//                         fontSize: 14.sp,
//                         color:
//                             isWithdrawal
//                                 ? AppColors.primaryColor
//                                 : AppColors.orangeF68504,
//                       ),
//                       size5w,
//                       !isWithdrawal
//                           ? InkWell(
//                             onTap: () {
//                               showCancelRequestBottomSheet(context, isDark);
//                             },
//                             child: SvgPicture.asset(
//                               "assets/icons/delete_icon.svg",
//                             ),
//                           )
//                           : SizedBox(),
//                     ],
//                   ),
//                 ],
//               ),
//             );
//           }).toList(),
//     );
//   }

//   Widget _changeRequestCard(bool isDark) {
//     return InkWell(
//       hoverColor: Colors.transparent,
//       highlightColor: Colors.transparent,
//       splashColor: Colors.transparent,
//       onTap: () => setState(() => isExpanded = !isExpanded),
//       child: Container(
//         margin: EdgeInsets.only(bottom: 12.h),
//         padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//         decoration: BoxDecoration(
//           color: isDark ? AppColors.black161616 : Colors.white,
//           borderRadius: BorderRadius.circular(16.r),
//           border: Border.all(
//             color: isDark ? AppColors.grey232323 : AppColors.greyEAEAEA,
//           ),
//         ),
//         child: Column(
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Row(
//                   children: [
//                     Container(
//                       height: 40.h,
//                       width: 40.h,
//                       alignment: Alignment.center,
//                       decoration: BoxDecoration(
//                         color: AppColors.orangeF68504.withOpacity(0.3),
//                         borderRadius: BorderRadius.circular(12.r),
//                       ),
//                       child: SvgPicture.asset("assets/icons/pending_icon.svg"),
//                     ),
//                     size10w,
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         customText(
//                           text: "CNIC Change",
//                           fontWeight: FontWeight.w500,
//                           fontSize: 14.sp,
//                           color: isDark ? Colors.white : AppColors.black111111,
//                         ),
//                         customText(
//                           text: "17 Sep, 2025",
//                           fontSize: 12.sp,
//                           color:
//                               isDark
//                                   ? AppColors.grey777777
//                                   : AppColors.grey666666,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 Row(
//                   children: [
//                     GestureDetector(
//                       onTap: () => setState(() => isExpanded = !isExpanded),
//                       child: Icon(
//                         isExpanded
//                             ? Icons.keyboard_arrow_up_rounded
//                             : Icons.keyboard_arrow_down_rounded,
//                         color:
//                             isDark
//                                 ? AppColors.grey777777
//                                 : AppColors.grey666666,
//                         size: 28.sp,
//                       ),
//                     ),
//                     size5w,
//                     InkWell(
//                       onTap: () {
//                         showCancelRequestBottomSheet(context, isDark);
//                       },
//                       child: SvgPicture.asset("assets/icons/delete_icon.svg"),
//                     ),
//                   ],
//                 ),
//               ],
//             ),

//             if (isExpanded) ...[
//               size10h,
//               Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.all(10.w),
//                 decoration: BoxDecoration(
//                   color:
//                       isDark
//                           ? AppColors.grey232323.withOpacity(0.3)
//                           : AppColors.whiteFAFAFA,
//                   borderRadius: BorderRadius.circular(12.r),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     customText(
//                       text: "New Details",
//                       fontWeight: FontWeight.w600,
//                       fontSize: 13.sp,
//                       color: isDark ? Colors.white : AppColors.black111111,
//                     ),
//                     size6h,
//                     customText(
//                       text: "UBL – Muhammad Ali Khan – PK8UNIL0000456789123456",
//                       fontSize: 12.sp,
//                       color:
//                           isDark ? AppColors.grey777777 : AppColors.grey666666,
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }
