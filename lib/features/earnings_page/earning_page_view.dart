import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../navigation/routes_constant.dart';
import 'earning_page_controller.dart';

class EarningPageView extends GetView<EarningPageController> {
  const EarningPageView({super.key});

  @override
  Widget build(BuildContext context) {
    // It's good practice to put the controller using Get.put() in your binding file
    // or before you use it. For this example, I'll put it here.
    Get.put(EarningPageController());

    return Scaffold(
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Stack(
      children: [
        // Top gradient background
        Container(
           // Covers top 40% of the screen
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff5459fb), Color(0xff1488cc)],
              stops: [0, 1],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        // Main content column
       Padding(
         padding: const EdgeInsets.all(16),
         child: Column(
              children: [
                _buildHeader(),
                _buildMainContentCard(),


              ],
            ),
       ),
        // Custom Bottom Navigation Bar at the bottom
      ],
    );
  }

  // Header section with title and total earnings
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.bar_chart_rounded, color: Colors.white, size: 36),
              const SizedBox(width: 12),
              Text(
                "Earnings",
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Obx(
                () => Text(
              "₹${controller.totalEarnings.value.toStringAsFixed(0)}",
              style: GoogleFonts.lato(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 48,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // White card containing the charts and breakdown
  Widget _buildMainContentCard() {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(
          Radius.circular(40)
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Container(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildEarningsOverview(),
                      const SizedBox(height: 24),
                      _buildEarningsBreakdown(),
                      const SizedBox(height: 24),

                    ],
                  ),
                ),
              ),
            ),
            _buildBottomNavBar(),
          ],
        ),
      ),
    );
  }

  // "Earnings Overview" section with bar chart
  Widget _buildEarningsOverview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Earnings Overview",
          style: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child:  SfCartesianChart(
              primaryXAxis: const CategoryAxis(
                majorGridLines: MajorGridLines(width: 0),
                axisLine: AxisLine(width: 0),
              ),
              primaryYAxis: const NumericAxis(isVisible: false),
              tooltipBehavior: controller.barChartTooltipBehavior,
              series: <CartesianSeries<ChartData, String>>[
                ColumnSeries<ChartData, String>(
                  dataSource: controller.weeklyEarnings,
                  xValueMapper: (ChartData data, _) => data.x,
                  yValueMapper: (ChartData data, _) => data.y,
                  name: 'Earnings',
                  color: const Color(0xff5459fb).withOpacity(0.8),
                  borderRadius: const BorderRadius.all(Radius.circular(8)),
                )
              ],
            ),

        ),
      ],
    );
  }

  // "Earnings Breakdown" section with pie chart and list
  Widget _buildEarningsBreakdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Earnings Breakdown",
          style: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            // Pie Chart
            SizedBox(
              height: 150,
              width: 150,
              child:  SfCircularChart(
                  tooltipBehavior: controller.pieChartTooltipBehavior,
                  series: <CircularSeries<PieData, String>>[
                    DoughnutSeries<PieData, String>(
                      dataSource: controller.earningsBreakdown,
                      xValueMapper: (PieData data, _) => data.x,
                      yValueMapper: (PieData data, _) => data.y,
                      dataLabelMapper: (PieData data, _) => data.text,
                      pointColorMapper: (PieData data, _) {
                        switch (data.x) {
                          case 'Sales':
                            return const Color(0xff1488cc);
                          case 'Referrals':
                            return const Color(0xff5459fb);
                          default:
                            return Colors.grey.shade300;
                        }
                      },
                      radius: '80%',
                      innerRadius: '60%',
                    )
                  ],
                ),

            ),
            const SizedBox(width: 24),
            // Breakdown List
            Expanded(
              child: Obx(
                    () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: controller.earningsBreakdown.map((data) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 6,
                            backgroundColor: data.x == 'Sales'
                                ? const Color(0xff1488cc)
                                : data.x == 'Referrals'
                                ? const Color(0xff5459fb)
                                : Colors.grey.shade300,
                          ),
                          const SizedBox(width: 8),
                          Text(data.x, style: GoogleFonts.lato(fontSize: 16)),
                          const Spacer(),
                          Text(
                            data.text,
                            style: GoogleFonts.lato(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.green),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBottomNavBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        InkWell(
          onTap: (){Get.offNamed(RoutesConstant.homePage);},
          child: Column(
            children: [
              Icon(Icons.home,color: Colors.grey,) ,Text("Home",style: GoogleFonts.lato(color: Colors.grey,fontSize: 12),),
            ],
          ),
        ),
        InkWell(
          onTap: (){Get.offNamed(RoutesConstant.walletPage);},
          child: Column(
            children: [
              Icon(Icons.account_balance_wallet,color: Colors.grey), Text("Wallet",style: GoogleFonts.lato(color: Colors.grey,fontSize: 12)),
            ],
          ),
        ),Column(
          children: [
            Icon(Icons.bar_chart,color: Colors.blue,), Text("Earnings",style: GoogleFonts.lato(color: Colors.blue,fontSize: 12)),
          ],
        ),InkWell(
          onTap: (){Get.offNamed(RoutesConstant.settingPage);},
          child: Column(
            children: [
              Icon(Icons.settings,color: Colors.grey,), Text("Settings",style: GoogleFonts.lato(color: Colors.grey,fontSize: 12)),
            ],
          ),
        ),

      ],
    );
  }
}