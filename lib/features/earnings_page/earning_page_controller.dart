import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

// --- CONTROLLER ---
// Manages the state and data for the earnings page.
class EarningPageController extends GetxController {
  // Observables for dynamic data
  final RxDouble totalEarnings = 40000.0.obs;
  late RxList<ChartData> weeklyEarnings;
  late RxList<PieData> earningsBreakdown;
  late TooltipBehavior barChartTooltipBehavior;
  late TooltipBehavior pieChartTooltipBehavior;

  @override
  void onInit() {
    super.onInit();
    // Initialize with dummy data
    weeklyEarnings = <ChartData>[
      ChartData('Mon', 12000),
      ChartData('Tue', 10000),
      ChartData('Wed', 14000),
      ChartData('Thu', 15000),
      ChartData('Fri', 13000),
      ChartData('Sat', 16000),
      ChartData('Sun', 18000),
    ].obs;

    earningsBreakdown = <PieData>[
      PieData('Sales', 27000, '₹27,000'),
      PieData('Referrals', 8000, '₹8,000'),
      PieData('Other', 5000, '₹5,000'),
    ].obs;

    // Initialize tooltip behaviors for charts
    barChartTooltipBehavior = TooltipBehavior(enable: true);
    pieChartTooltipBehavior = TooltipBehavior(enable: true);
  }
}

// --- DATA MODELS ---
// Simple data models for chart data.
class ChartData {
  ChartData(this.x, this.y);
  final String x;
  final double y;
}

class PieData {
  PieData(this.x, this.y, this.text);
  final String x;
  final double y;
  final String text;
}


// --- VIEW ---
// Builds the UI for the earnings page.

