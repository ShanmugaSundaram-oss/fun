import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'attendance_data.dart';
import 'login_page.dart';

class StudentPage extends StatelessWidget {
  final String studentId;
  const StudentPage({super.key, required this.studentId});

  void _logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    double percent = AttendanceData.getPercentage(studentId);
    int attended = AttendanceData.getAttended(studentId);
    int total = AttendanceData.getTotal(studentId);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularPercentIndicator(
              radius: 100,
              lineWidth: 15,
              percent: percent / 100,
              center: Text(
                "${percent.toStringAsFixed(1)}%",
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              progressColor: percent >= 75 ? Colors.green : Colors.red,
              backgroundColor: Colors.grey[300]!,
              circularStrokeCap: CircularStrokeCap.round,
              animation: true,
            ),
            const SizedBox(height: 20),
            Text("Attended $attended of $total classes"),
            const SizedBox(height: 10),
            percent >= 75
                ? const Text("✅ Eligible (>=75%)", style: TextStyle(color: Colors.green, fontSize: 16))
                : const Text("❌ Not Eligible (<75%)", style: TextStyle(color: Colors.red, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
