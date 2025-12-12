import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/constants/app_colors.dart';
import 'package:yazdaan/constants/text_helper.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final spots = [
    FlSpot(1, 2),
    FlSpot(2, 3.3),
    FlSpot(3, 3),
    FlSpot(4, 5),
    FlSpot(5, 3.5),
    FlSpot(6, 4),
    FlSpot(7, 3.8),
    FlSpot(8, 5),
    FlSpot(9, 4.5),
    FlSpot(10, 6),
    FlSpot(11, 5.5),
    FlSpot(12, 7),
  ];

  final customDots = [3];
  bool _isReady = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _isReady = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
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

              size40h,

              Center(
                child: Column(
                  children: [
                    Container(
                      height: 70.h,
                      width: 70.w,
                      alignment: Alignment.center,

                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        boxShadow: [filterBoxShadow],
                        border: Border.all(
                          color: AppColors.whiteFFFFFF,
                          width: 3,
                        ),

                        borderRadius: BorderRadius.circular(12.r),
                        gradient: RadialGradient(
                          colors: [Color(0xff199456), Color(0xff056A41)],
                        ),
                      ),
                      child: SvgPicture.asset(
                        "assets/icons/payments.svg",
                        height: 24.h,
                        width: 24.w,
                      ),
                    ),
                    size10h,
                    customText(
                      text: "PKR 20,520.00",
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColor,
                    ),

                    customText(
                      text: "Current Capital",

                      color: AppColors.grey666666,
                      fontSize: 14.sp,
                    ),
                  ],
                ),
              ),

              size40h,
              _isReady
                  ? SizedBox(
                    height: 350,
                    child: SingleChildScrollView(
                      padding: EdgeInsets.zero,
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      child: SizedBox(
                        width: spots.length * 75.0,
                        child: LineChart(
                          _buildChartData(spots, customDots, isDark),
                        ),
                      ),
                    ),
                  )
                  : const Center(child: CircularProgressIndicator()),
            ],
          ),
        ),
      ),
    );
  }

  LineChartData _buildChartData(
    List<FlSpot> spots,
    List<int> customDotIndices,
    bool? isDark,
  ) {
    return LineChartData(
      gridData: FlGridData(show: false),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 1,
            reservedSize: 30,
            getTitlesWidget: (value, meta) {
              switch (value.toInt()) {
                case 1:
                  return customText(text: "Jan", fontWeight: FontWeight.w500);
                case 2:
                  return customText(text: "Feb", fontWeight: FontWeight.w500);
                case 3:
                  return customText(text: "Mar", fontWeight: FontWeight.w500);
                case 4:
                  return customText(text: "Apr", fontWeight: FontWeight.w500);
                case 5:
                  return customText(text: "May", fontWeight: FontWeight.w500);
                case 6:
                  return customText(text: "Jun", fontWeight: FontWeight.w500);
                case 7:
                  return customText(text: "Jul", fontWeight: FontWeight.w500);
                case 8:
                  return customText(text: "Aug", fontWeight: FontWeight.w500);
                case 9:
                  return customText(text: "Sep", fontWeight: FontWeight.w500);
                case 10:
                  return customText(text: "Oct", fontWeight: FontWeight.w500);
                case 11:
                  return customText(text: "Nov", fontWeight: FontWeight.w500);
                case 12:
                  return customText(text: "Dec", fontWeight: FontWeight.w500);
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
      borderData: FlBorderData(show: false),

      minY: 0,
      maxY: 7,
      minX: 1,
      maxX: 17,

      clipData: FlClipData.none(),
      extraLinesData: ExtraLinesData(
        verticalLines: [
          VerticalLine(
            x: 4,
            strokeWidth: 33.w,
            color: Colors.transparent,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.greyD9D9D9.withOpacity(0.5),
                AppColors.green30CD94.withOpacity(0.33),
                AppColors.green30CD94.withOpacity(0.5),
              ],
            ),
          ),
        ],
      ),

      lineBarsData: [
        LineChartBarData(
          isCurved: true,
          color: AppColors.primaryColor,

          barWidth: 0.87,
          isStrokeCapRound: true,
          dotData: FlDotData(
            show: true,
            getDotPainter: (spot, percent, barData, index) {
              if (customDotIndices.contains(index)) {
                return FlDotCirclePainter(
                  radius: 6,
                  color: AppColors.primaryColor,
                  strokeWidth: 3,
                  strokeColor: Colors.white,
                );
              }
              return FlDotCirclePainter(radius: 0);
            },
          ),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: [
                AppColors.primaryColor,
                AppColors.greenCAFFFE.withOpacity(0.47),
                isDark! ? Colors.black : AppColors.whiteFFFFFF,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          spots: spots,
        ),
      ],
    );
  }
}
