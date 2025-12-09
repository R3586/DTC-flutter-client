import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class StatisticsScreen extends StatelessWidget {
  final Map<String, dynamic> stats;
  const StatisticsScreen({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    final tumorCounts = stats["tumor_counts"] ?? {};
    final labels = tumorCounts.keys.toList();
    final values = tumorCounts.values.map((e) => e.toDouble()).toList();

    return Scaffold(
      appBar: AppBar(title: Text("Estadísticas")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Clasificaciones por tipo de tumor",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Expanded(
              child: PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 45,
                  sections: List.generate(labels.length, (i) {
                    return PieChartSectionData(
                      value: values[i],
                      title: labels[i],
                      color: Colors.primaries[i % Colors.primaries.length],
                      radius: 90,
                      titleStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
