import 'package:flutter/material.dart';
import 'login_page.dart';
import 'mark_attendance_page.dart';
import 'view_students_page.dart';

class TeacherPage extends StatelessWidget {
  const TeacherPage({super.key});

  void _logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Teacher Dashboard"),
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
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(220, 60),
                backgroundColor: Colors.red,
              ),
              icon: const Icon(Icons.check_circle, color: Colors.white),
              label: const Text("Mark Attendance", style: TextStyle(color: Colors.white, fontSize: 18)),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MarkAttendancePage()),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(220, 60),
                backgroundColor: Colors.blue,
              ),
              icon: const Icon(Icons.pie_chart, color: Colors.white),
              label: const Text("View Student Info", style: TextStyle(color: Colors.white, fontSize: 18)),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ViewStudentsPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
