import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class RevenueChart extends StatelessWidget {
  const RevenueChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SizedBox(
          height: 300,
          child: LineChart(
            LineChartData(
              lineBarsData: [
                LineChartBarData(
                  spots: const [
                    FlSpot(0, 3),
                    FlSpot(1, 5),
                    FlSpot(2, 4),
                    FlSpot(3, 7),
                    FlSpot(4, 9),
                    FlSpot(5, 12),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}