import 'package:flutter/material.dart';
import 'attendance_data.dart';

class MarkAttendancePage extends StatefulWidget {
  const MarkAttendancePage({super.key});

  @override
  State<MarkAttendancePage> createState() => _MarkAttendancePageState();
}

class _MarkAttendancePageState extends State<MarkAttendancePage> {
  final Map<String, bool> presentToday = {};

  void _submit() {
    for (var stu in AttendanceData.students) {
      if (presentToday[stu] == true) {
        AttendanceData.markPresent(stu);
      } else {
        AttendanceData.markAbsent(stu);
      }
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Attendance submitted")),
    );
    setState(() => presentToday.clear());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mark Attendance")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Today: ${DateTime.now().toString().split(" ")[0]}"),
              TextButton(
                onPressed: () {
                  setState(() {
                    for (var stu in AttendanceData.students) {
                      presentToday[stu] = true;
                    }
                  });
                },
                child: const Text("All Present", style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (var stu in AttendanceData.students)
            CheckboxListTile(
              value: presentToday[stu] ?? false,
              title: Text("Student $stu"),
              subtitle: Text("Attendance: ${AttendanceData.getPercentage(stu).toStringAsFixed(1)}%"),
              onChanged: (val) {
                setState(() {
                  presentToday[stu] = val ?? false;
                });
              },
            ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _submit,
            child: const Text("Submit Attendance"),
          ),
        ],
      ),
    );
  }
}
