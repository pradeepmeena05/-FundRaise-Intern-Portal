import 'package:flutter/material.dart';
import 'package:internportal/screen/announcement_screen.dart';
import 'package:internportal/screen/dashboard_screen.dart';
import 'package:internportal/screen/leaderboard_screen.dart';
import 'package:internportal/screen/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
