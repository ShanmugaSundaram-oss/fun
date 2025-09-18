import 'package:flutter/material.dart';
import 'teacher_page.dart';
import 'student_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController idController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  void _login() {
    final id = idController.text.trim();
    final pass = passController.text.trim();

    if (id == "teacher" && pass == "1234") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const TeacherPage()),
      );
    } else if (id.startsWith("stu") && pass == "1234") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => StudentPage(studentId: id)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid credentials")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Card(
          elevation: 4,
          margin: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.apartment, color: Colors.red, size: 48),
                const SizedBox(height: 10),
                const Text(
                  "Smartendance",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: idController,
                  decoration: const InputDecoration(
                    labelText: "Register / Teacher ID",
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: passController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _login,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                  ),
                  child: const Text("Log in"),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Demo creds — Teacher: teacher/1234  Student: stu101..stu105 / 1234",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
