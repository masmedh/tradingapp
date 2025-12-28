import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ChartScreen extends StatelessWidget {
  const ChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data for chart
    final List<FlSpot> priceData = [
      FlSpot(0, 180),
      FlSpot(1, 182),
      FlSpot(2, 185),
      FlSpot(3, 190),
      FlSpot(4, 195),
      FlSpot(5, 192),
      FlSpot(6, 195),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stock Chart'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('AAPL - Apple Inc.', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            SizedBox(
              height: 250,
              child: LineChart(
                LineChartData(
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: priceData,
                      isCurved: true,
                      color: Colors.blue,
                      barWidth: 3,
                      dotData: FlDotData(show: false),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Text('Analytics:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('High: ₹195'),
            const Text('Low: ₹180'),
            const Text('Change: +₹15'),
          ],
        ),
      ),
    );
  }
}
