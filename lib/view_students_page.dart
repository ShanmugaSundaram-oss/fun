import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'attendance_data.dart';

class ViewStudentsPage extends StatelessWidget {
  const ViewStudentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final data = AttendanceData.getAllPercentages();

    return Scaffold(
      appBar: AppBar(title: const Text("Student Info")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: PieChart(
                dataMap: data,
                chartRadius: MediaQuery.of(context).size.width / 2,
                chartValuesOptions: const ChartValuesOptions(
                  showChartValuesInPercentage: true,
                ),
                legendOptions: const LegendOptions(
                  showLegends: true,
                  legendPosition: LegendPosition.bottom,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: data.entries.map((entry) {
                  return ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(entry.key),
                    trailing: Text("${entry.value.toStringAsFixed(1)}%"),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
