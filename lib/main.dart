import 'package:flutter/material.dart';
import 'package:health_app/pages/dashboard_page.dart';

void main() {
  runApp(const HealthTrackerApp());
}

class HealthTrackerApp extends StatelessWidget {
  const HealthTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'HealthTrackerApp',
      home: DashboardPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}