import 'package:flutter/material.dart';
import 'login_page.dart';
import 'theme.dart';

void main() {
  runApp(const SmartendanceApp());
}

class SmartendanceApp extends StatelessWidget {
  const SmartendanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Smartendance",
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const LoginPage(),
    );
  }
}
